"""Verify generated IDs, parse all embedded commands and exercise the pack after reload."""
import json
import math
import re
import shutil
import subprocess
import sys
import tempfile
import time
from collections import Counter
from pathlib import Path

from stage1 import OUT, PACK, RUNTIME, SRC, save
from stage3 import BASE, OPTIONAL, command, ui_command, ui_cleanup


def load(file):
    return json.loads(file.read_bytes())


def audit():
    names = {path.relative_to(BASE / 'function').with_suffix('').as_posix(): path
             for path in (BASE / 'function').rglob('*.mcfunction')}
    advancements = {path.relative_to(BASE / 'advancement').with_suffix('').as_posix(): load(path)
                    for path in (BASE / 'advancement').rglob('*.json')}
    assert len(names) == 2866 and len(advancements) == 174
    for name, doc in advancements.items():
        parent = doc.get('parent')
        if parent:
            assert parent.removeprefix('hp:') in advancements, (name, parent)
        if 'display' in doc:
            assert set(doc['display']['icon']) == {'id', 'components'}, name
    dynamic = load(OUT / 'stage3-dynamic.json')
    world = load(OUT / 'stage3-world.json')
    assert Counter(entry['kind'] for entry in dynamic) == {'click': 238, 'block': 113}
    assert len(world) == 884 and not load(OUT / 'stage3-errors.json')
    legacy = re.compile(r'\breplaceitem\b|\.tag\.|\b(?:tag|Count|ActiveEffects|Attributes|Damage|HideFlags|AttributeModifiers|Text[1-4]|BlockEntityTag|EntityTag):|\bparticle (?:minecraft:)?(?:dust|falling_dust|block) ')
    refs = Counter()
    commands = Counter()
    volumes = Counter()
    contexts = []
    def inspect(name, text):
        assert not legacy.search(text), (name, legacy.search(text))
        for target in re.findall(r'\bfunction (#?)hp:([\w./-]+)', text):
            tag, key = target
            if tag:
                assert key.startswith('legacy_optional/') and key.split('/', 1)[1] in OPTIONAL, key
            else:
                assert key in names, (name, key)
            refs[key] += 1
        for key in re.findall(r'\bonly hp:([\w./-]+)', text):
            assert key in advancements, (name, key)
        for key in re.findall(r'#hp:([\w./-]+)', text):
            assert any((BASE / 'tags' / kind / (key + '.json')).exists() for kind in ('block', 'function')), key
        for op, coords in re.findall(r'\b(fill|clone) ((?:[-~^\d.]+ ){6})', text):
            parts = coords.split()
            delta = [abs(float(a.lstrip('~^') or 0) - float(b.lstrip('~^') or 0))
                     for a, b in zip(parts[:3], parts[3:])]
            assert all(a.startswith('~') == b.startswith('~') for a, b in zip(parts[:3], parts[3:])), coords
            # Local coordinates rotate. Bound each axis by the diagonal, including rounding.
            volume = ((math.ceil(math.hypot(*delta)) + 1) ** 3 if '^' in coords
                      else math.prod(math.ceil(x) + 1 for x in delta))
            assert volume <= 32768, (name, coords, volume)
            volumes[op] = max(volumes[op], volume)
            volumes[op + '_checked'] += 1

    for name, file in names.items():
        lines = file.read_text(encoding='utf8').splitlines()
        source = (SRC / 'data/hp/functions' / (name + '.mcfunction')).read_text(encoding='utf8').splitlines()
        cursor = 0
        for i, old in enumerate(source, 1):
            source_line = old.strip()
            if 'hagridLayer2' in source_line and 'Passengers:' in source_line:
                source_line = command(source_line)
            expanded = ui_command(name, source_line).splitlines()
            new = lines[cursor]
            if len(expanded) > 1:
                assert lines[cursor:cursor+len(expanded)] == expanded, (name,i)
            cursor += max(1,len(expanded))
            if old.lstrip().startswith('#'):
                continue
            def context(line):
                return re.findall(r'\b(?:as|at|in|positioned|rotated|store result|store success) \S+', line.split(' run ')[0])
            if context(old) != context(new):
                contexts.append([name, i, context(old), context(new)])
        assert lines[cursor:] == (ui_cleanup() if name == 'server_strangeness/loop' else []), name
        text = '\n'.join(l for l in lines if not l.lstrip().startswith('#'))
        inspect(name, text)
        commands.update(re.findall(r'\b(item replace|particle|summon|data merge|store result|store success|clone|fill|setblock)\b', text))
    for obj in dynamic + world:
        inspect(obj['source'], obj['command'])
    assert {k.split('/', 1)[1] for k in refs if k.startswith('legacy_optional/')} == OPTIONAL
    save('stage3-contexts.json', contexts)
    stats = dict(functions=len(names), advancements=len(advancements), commands=commands, volumes=volumes,
                 world=len(world), dynamic=len(dynamic), world_changes=sum(
                     x['original'].lstrip('/') != x['command'] for x in world))
    save('stage3-audit.json', stats)
    print(stats, flush=True)
    return names, dynamic, world


def probes(dest, names, dynamic, world):
    # A required tag makes the server resolve every original function, without running all of them.
    tag = dest / 'data/check/tags/function/all.json'
    tag.parent.mkdir(parents=True)
    tag.write_text(json.dumps({'values': ['hp:' + key for key in names]}))
    folder = dest / 'data/check/function'
    folder.mkdir(parents=True)
    run = []
    for i, record in enumerate(dynamic + world):
        cmd = record['command']
        assert '\n' not in cmd and cmd
        (folder / f'p{i}.mcfunction').write_text(cmd + '\n', encoding='utf8')
        if i >= len(dynamic):
            continue  # World edits are only parsed, never replayed here.
        if cmd.startswith('setblock '):
            run.append('setblock ~ ~ ~ air')
        run.append(f'function check:p{i}')
        if cmd.startswith('setblock '):
            run.append('execute if data block ~ ~ ~ SpawnData.entity.HandItems[0].components."minecraft:damage" run scoreboard players add #spawn checks 1')
        run.append('scoreboard players add #ran checks 1')
    assert len(list(folder.glob('p*.mcfunction'))) == 1235
    (folder / 'run.mcfunction').write_text('\n'.join(run), encoding='utf8')


def verify(jar, eula):
    names, dynamic, world = audit()
    assert 'eula=true' in eula.read_text().splitlines()
    run = Path(tempfile.mkdtemp(prefix='stage3-', dir=RUNTIME))
    print(run, flush=True)
    shutil.copyfile(eula, run / 'eula.txt')
    (run / 'server.properties').write_text(
        'server-ip=127.0.0.1\nserver-port=0\nwhite-list=true\nview-distance=2\nsimulation-distance=3\nenable-command-block=true\n')
    dest = run / 'world/datapacks/hp'
    shutil.copytree(PACK, dest)
    probes(dest, names, dynamic, world)
    log = run / 'check.log'

    def output():
        return log.read_text(encoding='utf8', errors='replace')

    def wait(marker, count=1):
        for _ in range(360):
            if output().count(marker) >= count:
                return
            if process.poll() is not None:
                break
            time.sleep(.5)
        raise AssertionError((marker, log))

    def send(*lines):
        process.stdin.write(('\n'.join(lines) + '\n').encode())
        process.stdin.flush()

    with log.open('wb') as stream, subprocess.Popen(
            ['java', '-Xmx2G', '-jar', str(jar.resolve()), 'nogui'], cwd=run,
            stdin=subprocess.PIPE, stdout=stream, stderr=subprocess.STDOUT) as process:
        try:
            wait('Done (')
            send('datapack list enabled', 'reload')
            wait('Loaded 1573 advancements', 2)
            send('datapack list enabled', 'forceload add 0 0', 'scoreboard objectives add checks dummy',
                 'gamerule maxCommandChainLength', 'gamerule maxCommandForkCount')
            time.sleep(2)
            send('execute positioned 5 200 5 run function check:run',
                 'execute if score #ran checks matches 351 run say ALL_DISPATCHED',
                 'execute if score #spawn checks matches 32 run say SPAWNERS_OK',
                 'scoreboard objectives add questID dummy',
                 'summon armor_stand 4 200 4 {NoGravity:1b,Tags:["setupQuests"],UUID:[I;0,3,0,7]}',
                 'setblock 4 199 4 command_block',
                 'scoreboard players set 0-0-3-0-7 questID 1',
                 'execute as 0-0-3-0-7 at @s run function hp:quests/draw_quest',
                 'data get block 4 199 4 Command',
                 'setblock 4 198 4 redstone_block',
                 'say STAGE3_SENT')
            wait('[Server] STAGE3_SENT')
            time.sleep(2)
            send('data get block 4 199 4 LastExecution', 'stop')
            process.wait(timeout=90)
        finally:
            if process.poll() is None:
                process.kill()
    text = output()
    errors = [l[:240] for l in text.splitlines() if ('/ERROR]' in l and 'Yggdrasil Key Fetcher' not in l)
              or re.search(r'Unknown function|Failed to load|Couldn.t load tag|Command execution stopped|fork limit', l)]
    assert not errors, errors[:8]
    assert process.returncode == 0 and text.count('file/hp (world)') >= 2
    for marker in ('ALL_DISPATCHED', 'SPAWNERS_OK', 'the_letter_from_no_one/function'):
        assert marker in text, (marker, log)
    assert re.search(r'4, 199, 4 has the following block data: [1-9]\d*L', text), log
    print('Stage 3 reload, dynamic dispatch and command block passed.')


if __name__ == '__main__':
    verify(*map(Path, sys.argv[1:]))

"""Round-trip Stage 2 items in a disposable vanilla world."""
import json
import re
import struct
import time
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from stage1 import PACK, ROOT, RUNTIME, SRC, save
from stage2 import BASE, FUNCTIONS, HEAD, ICON, LUMOS, MOD_ID, special_samples

HOLDER = '@e[tag=questHolder,limit=1]'
ACTOR = '@e[tag=actor,limit=1]'
LETTER = 'quests/quests/the_letter_from_no_one/function'
DRAW = 'draw_hotbar/draw_hogwarts_letter'


def server(run, jar, label, commands, java='java'):
    log = run / (label + '.log')
    with log.open('wb') as output:
        with subprocess.Popen([str(java), '-Xmx2G', '-jar',
                               str(jar.resolve()), 'nogui'], cwd=run, stdin=subprocess.PIPE,
                              stdout=output, stderr=subprocess.STDOUT) as proc:
            try:
                for _ in range(360):
                    if proc.poll() is not None or b'Done (' in log.read_bytes():
                        break
                    time.sleep(.5)
                else:
                    raise TimeoutError(log)
                time.sleep(2)
                proc.communicate(('\n'.join(commands + ['save-all flush', 'stop']) + '\n').encode(), timeout=60)
                assert proc.returncode == 0, log
            finally:
                if proc.poll() is None:
                    proc.kill()
    text = log.read_text(encoding='utf8', errors='replace')
    assert 'Stopping server' in text and 'Done (' in text, log
    return text


def fixture(java8, old, eula):
    assert 'eula=true' in eula.read_text().splitlines()
    run = Path(tempfile.mkdtemp(prefix='items-', dir=RUNTIME))
    print(run, flush=True)
    shutil.copyfile(eula, run / 'eula.txt')
    (run / 'server.properties').write_text(
        'server-ip=127.0.0.1\nserver-port=0\nwhite-list=true\nview-distance=3\nsimulation-distance=3\n')
    source = SRC / 'data/hp/functions'
    reset = (source / 'misc/reset_player.mcfunction').read_text(encoding='utf8')
    armor = next(line.split('{ArmorItems: ')[1].split(']}')[0] + ']'
                 for line in reset.splitlines() if 'quests.theLetterFromNoOne' in line)
    draw = (source / (DRAW + '.mcfunction')).read_text(encoding='utf8')
    hoe = next(line.split('hotbar.0 ')[1] for line in draw.splitlines() if 'hotbar.0 ' in line)
    text = server(run, old, 'legacy', [
        'setworldspawn 0 200 0', 'forceload add 0 0',
        'summon armor_stand 1 200 1 {NoGravity:1b,Tags:["questHolder","inventory"],ArmorItems:' + armor + '}',
        'setblock 2 200 2 chest', 'replaceitem block 2 200 2 container.0 ' + hoe,
        'data get block 2 200 2 Items', 'data get entity ' + HOLDER + ' ArmorItems'], java8)
    assert 'quests.theLetterFromNoOne' in text and 'qDetect' in text, run
    return run


KEY = HEAD + '"quests.theLetterFromNoOne"'
COUNT = HEAD + '"invItem.HogwartsLetter.count"'
AS = 'execute as ' + ACTOR + ' run '


def lines(name):
    return (BASE / 'function' / (name + '.mcfunction')).read_text(encoding='utf8').splitlines()


def models():
    """Resolve unbreakable damage overrides with the client's float precision."""
    def single(value):
        return struct.unpack('f', struct.pack('f', value))[0]

    registry = json.loads((RUNTIME / 'generated/reports/items.json').read_bytes())
    base = ROOT / 'resources/assets/minecraft/models'
    resolved = {}
    for name in FUNCTIONS:
        old = (SRC / 'data/hp/functions' / (name + '.mcfunction')).read_text(encoding='utf8')
        before = re.findall(r'replaceitem entity .*? minecraft:(\w+)\{.*?Damage:(\d+)', old)
        after = re.findall(r'with minecraft:(\w+)\[minecraft:damage=(\d+),minecraft:unbreakable=', '\n'.join(lines(name)))
        assert before == after, name
        for item, value in after + ([('iron_hoe', '210')] if name == LETTER else []):
            ratio = single(int(value) / registry['minecraft:' + item]['components']['minecraft:max_damage'])
            overrides = json.loads((base / 'item' / (item + '.json')).read_bytes())['overrides']
            matches = [o['model'] for o in overrides if not o['predicate'].get('damaged', 0)
                       and single(o['predicate'].get('damage', 0)) <= ratio]
            assert matches and (base / (matches[-1] + '.json')).exists(), (item, value)
            resolved[item + '/' + value] = matches[-1]
    assert resolved['golden_hoe/32'] == 'guis/hidden'
    assert resolved['iron_hoe/210'].endswith('/the_letter_from_no_one_completed')
    assert resolved['diamond_axe/1491'].endswith('/tracking_the_letter_from_no_one_1')
    save('stage2-models.json', resolved)
    print('Resolved models:', len(resolved))


def validate(run, jar):
    models()
    pack = run / 'world/datapacks/hp'
    for name in ['pack.mcmeta', 'data/hp/advancement/quests/root.json',
                 'data/hp/advancement/quests/' + ICON + '.json'] + [
                     'data/hp/function/' + n + '.mcfunction' for n in FUNCTIONS + ['quests/quest_completed']]:
        (pack / name).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PACK / name, pack / name)
    # Count the completion UI event without requiring an online player.
    (pack / 'data/hp/function/quests/advancement_ui_space.mcfunction').write_text(
        'scoreboard players add @s events 1\n')
    hoe = next(l.split(' with ')[1] for l in lines(DRAW) if 'hotbar.0 with ' in l)
    reset = next(l.split(' run data merge entity 0-0-5-0-1 ')[1] for l in lines('misc/reset_player')
                 if 'quests.theLetterFromNoOne' in l)
    expected = []
    def test(name, condition):
        expected.append('CHECK_' + name + '_OK')
        return 'execute ' + condition + ' run say ' + expected[-1]

    def score(key, value):
        return f'if score {ACTOR} {key} matches {value}'

    def stored(name, key, value):
        command = f'store result score #test tmp run data get entity {HOLDER} {key}'
        return ['execute ' + command, test(name, f'if score #test tmp matches {value}')]

    def check(label, commands):
        text = server(run, jar, label, commands)
        failures = [line[:220] for line in text.splitlines() if '/ERROR]' in line or 'Unknown or incomplete' in line]
        missing = [m for m in expected if text.count('[Server] ' + m) != 1]
        print(label, 'checks', len(expected), 'missing', missing, 'errors', failures[:5], flush=True)
        assert not missing and not failures, run
        expected.clear()

    custom = 'minecraft:custom_data~{qDetect:1b}'
    attr = 'minecraft:attribute_modifiers'
    path = 'Items[{Slot:0b}].components."' + attr + '".modifiers'
    match = '[{id:"' + MOD_ID + '",amount:-99999.0d,operation:"add_value",type:"minecraft:generic.attack_speed"}]'
    dropper, block, command = special_samples()
    point = 'Items[0].components."minecraft:custom_data".Enchantments[9].lvl'
    check('upgrade', [
        'data get entity ' + HOLDER + ' ArmorItems', 'data get block 2 200 2 Items',
        *['scoreboard objectives add ' + key + ' dummy' for key in
          'questID questState trackedQuestID trackQuestState questQueueID questQueue events tmp InvItemID InvItemCount pressQ'.split()],
        'summon armor_stand 3 200 3 {NoGravity:1b,Tags:["actor","invTutorial"]}',
        *stored('legacy', KEY, 1), *stored('legacyCount', COUNT, 1),
        test('legacyItem', 'if items block 2 200 2 container.0 golden_hoe[damage=32,' + custom + ']'),
        test('legacyMod', 'if data block 2 200 2 ' + path + match),
        'execute store result score #written tmp run item replace block 2 200 2 container.1 with ' + hoe,
        test('result', 'if score #written tmp matches 1'),
        test('newItem', 'if items block 2 200 2 container.1 golden_hoe[damage=32,' + custom + ']'),
        test('newMod', 'if data block 2 200 2 ' + path.replace('0b','1b') + match),
        'data modify storage hp:test old set from block 2 200 2 Items[{Slot:0b}].components',
        'execute store success score #different tmp run data modify storage hp:test old set from block 2 200 2 Items[{Slot:1b}].components',
        test('sameComponents', 'if score #different tmp matches 0'),
        'item replace entity ' + ACTOR + ' weapon.mainhand from block 2 200 2 container.0',
        'item replace entity ' + ACTOR + ' weapon.offhand from block 2 200 2 container.1',
        test('bothHands', 'if items entity ' + ACTOR + ' weapon.mainhand golden_hoe[damage=32] if items entity ' + ACTOR + ' weapon.offhand golden_hoe[damage=32]'),
        'item replace entity ' + ACTOR + ' weapon.mainhand with air',
        test('clear', 'unless items entity ' + ACTOR + ' weapon.mainhand *'),
        'item replace entity ' + ACTOR + ' weapon.mainhand with ' + hoe,
        'item replace entity ' + ACTOR + ' weapon.mainhand from block 2 200 2 container.0',
        test('reequip', 'if data entity ' + ACTOR + ' HandItems[0].components."' + attr + '".modifiers' + match),
        'tag ' + ACTOR + ' add takeOverInventory', AS + 'scoreboard players set @s pressQ 1',
        AS + 'function hp:input/input',
        test('pressQ', score('pressQ', 0) + ' if items entity ' + ACTOR + ' weapon.mainhand golden_hoe[damage=32,' + custom + ']'),
        'tag ' + ACTOR + ' remove takeOverInventory',
        'item replace block 2 200 2 container.2 with golden_hoe[custom_data={qDetect:1b,extra:1}]',
        test('default', 'if items block 2 200 2 container.2 golden_hoe[damage=0,' + custom + ']'),
        'item replace block 2 200 2 container.2 with air',
        test('empty', 'unless items block 2 200 2 container.2 *'),
        'execute positioned 5 200 5 run ' + dropper,
        'data modify block 5 0 5 ' + point + ' set value 17',
        'execute store result score #point tmp run data get block 5 0 5 ' + point,
        test('pathIndex', 'if score #point tmp matches 17'),
        'item replace block 2 200 2 container.3 with ' + block,
        test('editorItem', 'if data block 2 200 2 Items[{Slot:3b}].components."minecraft:block_entity_data".Command'),
        'execute positioned 6 200 6 run ' + command,
        test('spawnData', 'if data block 6 200 6 SpawnData.entity.HandItems[0].components."minecraft:damage"'),
        'tag ' + ACTOR + ' add lumosScreenFade', AS + 'function hp:' + LUMOS,
        test('lumos', 'if items entity ' + ACTOR + ' weapon.offhand carrot_on_a_stick[damage=13,custom_data~{fDetect:1b}]'),
        'item replace entity ' + HOLDER + ' armor.head with air',
        test('resetEmpty', 'unless items entity ' + HOLDER + ' armor.head *'),
        'data merge entity ' + HOLDER + ' ' + reset,
        *stored('newState', KEY, 1),
        AS + 'scoreboard players set @s trackedQuestID 1', AS + 'function hp:' + LETTER,
        test('track', score('trackQuestState', 1) + ' ' + score('questID', 1)),
        AS + 'scoreboard players set @s InvItemID 79', AS + 'scoreboard players set @s InvItemCount 2',
        AS + 'function hp:inventory/give_player_item', *stored('count', COUNT, 3),
        'tag ' + ACTOR + ' remove invTutorial', AS + 'function hp:' + LETTER,
        *stored('complete', KEY, -1), test('queue', score('questQueueID', 2)),
        test('once', score('events', 1)), 'data get entity ' + HOLDER + ' ArmorItems'])
    check('restart', [
        *stored('saved', KEY, -1), *stored('preserve', COUNT, 3),
        'execute store result score ' + ACTOR + ' questState run data get entity ' + HOLDER + ' ' + KEY,
        AS + 'execute if score @s questState matches 1.. run function hp:' + LETTER,
        test('noRepeat', score('events', 1)),
        test('persistItem', 'if items block 2 200 2 container.1 golden_hoe[damage=32,' + custom + ']')])


if __name__ == '__main__':
    java8, old, jar, eula = map(Path, sys.argv[1:])
    validate(fixture(java8, old, eula), jar)

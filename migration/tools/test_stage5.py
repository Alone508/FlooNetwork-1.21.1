"""Exercise a disposable server copy. Never use the source or release as a test server."""
import shutil
import re
import socket
import subprocess
import sys
import time
from pathlib import Path

from stage5 import BASE, RUNTIME, props

SAMPLE = ['time query gametime', 'scoreboard players get serverTimer1 global',
          'scoreboard players get serverTimer2 global', 'scoreboard players get serverRestartCommandBlocks global',
          'data get block 10010 65 12 auto', 'data get block 10006 65 12 LastExecution',
          'data get block 10002 65 12 LastExecution'] + [
              f'data get block {10011-i} 65 {(-8 if i%2 else 12)} LastExecution' for i in range(1,5)]


def verify(log):
    text = log.read_text(encoding='utf8', errors='replace')
    times = re.findall(r'The time is (\d+)', text)
    timers = [re.findall(fr'serverTimer{i} has (\d+)', text) for i in (1,2)]
    assert timers[0] == timers[1] and len(times) == len(timers[0]) >= 3
    assert len(set(int(t)-int(s) for t,s in zip(times,timers[0]))) == 1
    assert int(times[-1]) > int(times[0])
    assert re.findall('serverRestartCommandBlocks has (\\d+)', text) == ['0']*len(times)
    for command in SAMPLE[5:]:
        pos = ', '.join(command.split()[3:6])
        assert re.findall(pos + r' has the following block data: (\d+)L', text) == times, pos
    assert 'All dimensions are saved' in text
    return text


def slots(player):
    """Run on frozen disposable test world only. Overwrites all four test quest states."""
    for i in range(1, 5):
        x, z = 10011-i, 12 if i%2 else -8
        yield 'tag @a remove activePlayer'
        yield f'tag {player} add activePlayer'
        yield f'scoreboard players set {player} playerID {i}'
        yield 'tag @e[tag=questHolder] remove questHolder'
        yield f'tag 0-0-5-0-{i} add questHolder'
        yield f'scoreboard players set {player} questID 1'
        for value in [0, i]:
            yield f'scoreboard players set {player} questState {value}'
            yield f'execute as {player} at @s run function hp:quests/set_quest'
            yield f'data get block {x} 65 {z} Command'
        yield f'data get block {x} 65 {4-z} Command'
        yield f'data get block {x} 65 {z + (-1 if i%2 else 1)} Command'
    for i in range(1,5):
        yield f'data get entity 0-0-5-0-{i} ArmorItems[3].components."minecraft:custom_data"."quests.theLetterFromNoOne"'


def test(jar, run, interactive=False):
    world = run / 'world'
    shutil.copytree(BASE / 'converted/world', world)
    shutil.copy2(RUNTIME / 'eula.txt', run)
    props(run, True)
    if interactive:
        with socket.socket() as sock:
            sock.bind(('127.0.0.1', 0))
            port = sock.getsockname()[1]
        (run / 'port').write_text(str(port))
        config = run / 'server.properties'
        config.write_text(config.read_text().replace('server-port=0', f'server-port={port}').replace(
            'white-list=true', 'white-list=false\nonline-mode=false\nmax-players=2'))
    for i in range(1 if interactive else 3):
        log = run / f'session{i}.log'
        with log.open('xb') as out:
            proc = subprocess.Popen(['java', '-Xmx4G', '-jar', str(jar.resolve()), 'nogui'], cwd=run,
                                    stdin=subprocess.PIPE, stdout=out, stderr=subprocess.STDOUT)

            def send(lines):
                proc.stdin.write(('\n'.join(lines)+'\n').encode())
                proc.stdin.flush()

            try:
                for _ in range(240):
                    if proc.poll() is not None:
                        raise RuntimeError(log)
                    if 'Done (' in log.read_text(encoding='utf8', errors='replace'):
                        break
                    time.sleep(1)
                else:
                    raise TimeoutError(log)
                send(['datapack list enabled', 'forceload query', 'gamerule spawnChunkRadius'])
                for _ in range(3):
                    time.sleep(2)
                    send(SAMPLE)
                if interactive:
                    for _ in range(1200):
                        if (run / 'cmd').exists():
                            lines = (run / 'cmd').read_text(encoding='utf-8-sig').splitlines()
                            (run / 'cmd').unlink()
                            if lines == ['stop']:
                                break
                            send(lines)
                        time.sleep(.5)
                elif not i:
                    send(['forceload add 20000 20000 20031 20031'])
                    time.sleep(5)
                    send(['execute if biome 20000 0 20000 minecraft:the_void run say VOID_OK',
                          'execute if block 20000 -64 20000 minecraft:air run say AIR_OK'])
                    send([f'place template minecraft:{p.stem} 20000 80 20000'
                          for p in sorted((world / 'generated').rglob('*.nbt')) if p.stat().st_size])
                    send(['forceload remove 20000 20000 20031 20031'] + SAMPLE)
            finally:
                if proc.poll() is None:
                    proc.communicate(b'stop\n', timeout=180)
        if not interactive:
            text = verify(log)
            if not i:
                assert 'VOID_OK' in text and 'AIR_OK' in text
                assert text.count('Loaded template "') == 23
        print(log, flush=True)


if __name__ == '__main__':
    test(Path(sys.argv[1]), BASE / sys.argv[2], '--players' in sys.argv)

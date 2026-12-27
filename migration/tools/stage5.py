"""Prepare a new isolated world and run the vanilla offline upgrade."""
import shutil
import subprocess
import sys
from pathlib import Path

from stage1 import ROOT, OUT, PACK, RUNTIME
sys.path.insert(0, str(OUT / 'python'))
import nbtlib as n

BASE = OUT / 'stage5'
TICK = 'data/minecraft/tags/function/tick.json'


def props(run, live):
    (run / 'server.properties').write_text(
        'server-ip=127.0.0.1\nserver-port=0\nwhite-list=true\nview-distance=4\nsimulation-distance=4\n'
        'enable-command-block=' + str(live).lower() + '\n')


def serve(run, jar, commands, log, upgrade=False):
    args = ['java', '-Xmx5G', '-jar', str(jar.resolve()), 'nogui']
    if upgrade:
        args.append('--forceUpgrade')
    with (run / log).open('xb') as out:
        subprocess.run(args, cwd=run, input=(commands + '\nstop\n').encode(),
                       stdout=out, stderr=subprocess.STDOUT, check=True, timeout=7200)
    text = (run / log).read_text(encoding='utf8', errors='replace')
    if 'All dimensions are saved' not in text:
        raise RuntimeError(run / log)
    return text


def prepare(jar):
    if 'eula=true' not in (RUNTIME/'eula.txt').read_text().splitlines():
        raise ValueError('An existing accepted server eula.txt is required')
    BASE.mkdir()
    snap = BASE / 'snapshot'
    snap.mkdir()
    for key in ['region', 'DIM-1', 'DIM1', 'poi', 'generated', 'data', 'datapacks', 'resources',
                'level.dat', 'level.dat_old', 'icon.png', 'uid.dat', 'entities', 'players',
                'playerdata', 'advancements', 'stats']:
        src = ROOT / key
        if src.exists():
            (shutil.copytree if src.is_dir() else shutil.copy2)(src, snap / key)
    upgrade(snap, jar)


def upgrade(snap, jar):
    run = BASE / 'converted'
    world = run / 'world'
    shutil.copytree(snap, world, ignore=shutil.ignore_patterns('resources', 'datapacks'))
    level = n.load(world / 'level.dat')
    packs = level['Data']['DataPacks']
    if 'vanilla' in packs['Disabled']:
        packs['Disabled'].remove('vanilla')
        packs['Enabled'].insert(0, n.String('vanilla'))
        level.save()
    shutil.copytree(PACK, world / 'datapacks/hp')
    (world / 'datapacks/hp' / TICK).write_text('{"values":[]}')
    shutil.copy2(OUT / 'resources.zip', world)
    shutil.copy2(RUNTIME / 'eula.txt', run)
    props(run, False)
    serve(run, jar, 'datapack list enabled\nforceload query', 'upgrade.log', True)


def restore():
    run = BASE / 'converted'
    world = run / 'world'
    counts = n.load(world / 'data/idcounts.dat')
    if 'map' in counts and 'data' not in counts:
        assert counts['map'] >= max(int(f.stem[4:]) for f in (world/'data').glob('map_*.dat'))
        counts['data'] = n.Compound({'map': counts.pop('map')})
        counts['DataVersion'] = n.Int(3955)
        counts.save(gzipped=True)
    shutil.copy2(PACK / TICK, world / 'datapacks/hp' / TICK)
    props(run, True)


if __name__ == '__main__':
    if sys.argv[1] == 'restore':
        from compare5 import compare
        compare()
        restore()
    else:
        prepare(Path(sys.argv[1]))

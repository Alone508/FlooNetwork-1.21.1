"""Run a local 1.21.1 discovery test with a previously accepted server EULA."""
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from stage1 import PACK, RUNTIME


def smoke(jar, eula):
    if 'eula=true' not in eula.read_text().splitlines():
        raise ValueError('Provide the eula.txt of your existing licensed server')
    run = Path(tempfile.mkdtemp(prefix='smoke-', dir=RUNTIME))
    shutil.copyfile(eula, run / 'eula.txt')
    (run / 'server.properties').write_text(
        'server-ip=127.0.0.1\nserver-port=0\nwhite-list=true\nview-distance=2\nsimulation-distance=3\n')
    dest = run / 'world/datapacks/hp'
    shutil.copytree(PACK, dest)
    with (dest / 'data/hp/function/stage1_probe.mcfunction').open('x') as probe:
        probe.write('say FLOO_STAGE1_OK\n')
    log = run / 'check.log'
    print(log, flush=True)
    with log.open('wb') as output:
        subprocess.run(['java', '-Xmx2G', '-jar', str(jar.resolve()), 'nogui'], cwd=run,
                       input=b'datapack list enabled\nfunction hp:stage1_probe\nstop\n',
                       stdout=output, stderr=subprocess.STDOUT, timeout=180, check=True)
    lines = log.read_text(encoding='utf8', errors='replace').splitlines()
    assert any('enabled:' in line and 'file/hp' in line for line in lines)
    assert any('[Server] FLOO_STAGE1_OK' in line for line in lines)
    for line in lines:
        if '/ERROR]' in line and not any(msg in line for msg in (
                'Failed to load function hp:', 'Parsing error loading custom advancement hp:')):
            raise RuntimeError(line)
    print('Discovery passed. Remaining function and advancement failures:',
          sum('Failed to load function hp:' in line for line in lines),
          sum('Parsing error loading custom advancement hp:' in line for line in lines))


if __name__ == '__main__':
    smoke(Path(sys.argv[1]), Path(sys.argv[2]))

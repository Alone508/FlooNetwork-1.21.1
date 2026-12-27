"""Build the 1.21.1 world from native sources. Python 3.11+, no game launch."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import re
import sys
import tempfile
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED, ZIP_STORED

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'migration/tools'))
from references import nbt

WORLD = ROOT / 'world'
PACK = ROOT / 'resourcepack'
DIST = ROOT / 'dist'
BASE = 'FlooNetwork-1.21.1'
WORLD_ROOTS = {'level.dat','icon.png','region','entities','poi','data','generated',
               'DIM-1','DIM1','datapacks'}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sources(folder):
    result = {}
    for path in sorted(folder.rglob('*')):
        rel = path.relative_to(folder)
        require(not path.is_symlink(), rel)
        if folder == WORLD and rel.as_posix() == 'resources.zip':
            continue
        allowed = WORLD_ROOTS if folder == WORLD else {'pack.mcmeta','pack.png','assets','credits'}
        require(rel.parts[0] in allowed, f'Unexpected input (use a clean copy): {rel}')
        if path.is_file():
            # RC2 includes a literal .png filename in the block atlas.
            if rel.as_posix() != 'assets/minecraft/textures/block/.png':
                require(not path.name.startswith('.') and not path.name.endswith(('.tmp','.bak','.log')), rel)
            result[rel.as_posix()] = path
    return result


def validate(world, pack):
    level = nbt(gzip.decompress(world['level.dat'].read_bytes()))['Data']
    require(level['DataVersion'] == 3955 and 'Player' not in level, 'Wrong version or embedded player')
    require(level['DataPacks']['Enabled'] == ['vanilla','file/hp'], 'Pack order')
    for key in ('data/scoreboard.dat','data/idcounts.dat','icon.png'):
        require(world[key].stat().st_size, key)
    for folder in ('region','entities','poi'):
        require(any(k.startswith(folder+'/') and k.endswith('.mca') for k in world), folder)
    for k in world:
        if k.startswith('datapacks/'):
            require(k.startswith('datapacks/hp/'), k)
    for items in (world,pack):
        for k,path in items.items():
            if k.endswith(('.json','.mcmeta')):
                json.loads(path.read_bytes())
    for path, version in [(world['datapacks/hp/pack.mcmeta'],48),(pack['pack.mcmeta'],34)]:
        require(json.loads(path.read_bytes())['pack']['pack_format'] == version, path)
    tick = world['datapacks/hp/data/minecraft/tags/function/tick.json']
    require(json.loads(tick.read_bytes())['values'] == ['hp:server_strangeness/loop'], tick)
    require('datapacks/hp/data/hp/function/server_strangeness/loop.mcfunction' in world, 'tick')
    require('assets/minecraft/sounds.json' in pack, 'sounds')
    if not world['generated/minecraft/structures/ror10.nbt'].stat().st_size:
        print('Known issue: ror10.nbt is empty; retained without changes.')


def archive(files, output, prefix=''):
    expected = {}
    with ZipFile(output,'x') as out:
        for key,path in sorted(files.items()):
            data = path.read_bytes()
            info = ZipInfo(prefix + key)
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            method = ZIP_STORED if key.endswith(('.mca','.zip')) else ZIP_DEFLATED
            out.writestr(info, data, compress_type=method, compresslevel=6)
            expected[info.filename] = digest(data)
    with ZipFile(output) as check:
        require(check.namelist() == list(expected), output)
        for key,sha in expected.items():
            require(digest(check.read(key)) == sha, key)
    return expected


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('version', help='New label, e.g. rc3')
    label = parser.parse_args().version
    require(re.fullmatch(r'[a-z0-9][a-z0-9._-]*',label) and not label.endswith('.'), label)
    require(__debug__, 'Do not disable assertions')
    target = DIST/label
    require(not target.exists(), f'Archive already exists: {target}')
    world, pack = sources(WORLD), sources(PACK)
    validate(world,pack)
    DIST.mkdir(exist_ok=True)
    name = BASE+'-'+label
    with tempfile.TemporaryDirectory(dir=DIST) as work:
        temp = Path(work)
        build = temp/'release'
        build.mkdir()
        resource = temp/'resources.zip'
        archive(pack,resource)
        output = build/(name+'.zip')
        files = archive({**world,'resources.zip':resource},output,name+'/')
        with (build/'files.sha256').open('w',encoding='utf8',newline='\n') as f:
            for k,sha in files.items():
                f.write(f'{sha}  {k}\n')
        with (build/'SHA256SUMS').open('w',encoding='utf8',newline='\n') as f:
            for path in (output,build/'files.sha256'):
                with path.open('rb') as stream:
                    f.write(hashlib.file_digest(stream,'sha256').hexdigest()+'  '+path.name+'\n')
        resource.replace(WORLD/'resources.zip')
        build.rename(target)
    print(target/output.name, len(files), 'world files;', len(pack), 'pack entries')


if __name__ == '__main__':
    main()

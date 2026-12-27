"""Offline release checks. Keep reports outside the playable directory."""
import argparse
import hashlib
import json
import re
import uuid
import struct
from zipfile import ZipFile

from stage1 import OUT, PACK
from stage5 import BASE, TICK, n
from stage6 import prepare
from world5 import scan

RUN = OUT/'stage7'


def digest(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def manifest(folder):
    return {f.relative_to(folder).as_posix():digest(f)
            for f in sorted(folder.rglob('*')) if f.is_file()}


def check_world(world, report):
    level = n.load(world/'level.dat')['Data']
    assert level['DataVersion'] == 3955 and 'Player' not in level
    assert level['DataPacks']['Enabled'].unpack() == ['vanilla','file/hp']
    assert not (world/'session.lock').exists()
    for folder in ('playerdata','players','stats','advancements'):
        assert not any((world/folder).rglob('*')), folder
    hp = world/'datapacks/hp'
    assert list((world/'datapacks').iterdir()) == [hp]
    assert json.loads((hp/TICK).read_bytes()) == {'values':['hp:server_strangeness/loop']}
    meta = json.loads((hp/'pack.mcmeta').read_bytes())
    assert meta['pack']['pack_format'] == 48
    assert meta['filter']['block'] == [{'namespace':'minecraft','path':'advancement/.*'}]
    with ZipFile(world/'resources.zip') as archive:
        assert json.loads(archive.read('pack.mcmeta'))['pack']['pack_format'] == 34
        assert archive.testzip() is None
    assert digest(world/'resources.zip') == digest(OUT/'resources.zip')
    assert manifest(hp) == manifest(PACK)
    old = json.loads((BASE/'converted.json').read_bytes())
    for key in ('commands','signs','structures'):
        assert old[key] == report[key], key
    assert report['commands']['./10010,65,12'][2] == 1
    assert report['counts']['./region'] == old['counts']['./region']
    for group in ('entities','containers'):
        assert old[group].keys() == report[group].keys()
    bases = bodies = routes = parrots = 0
    positions = {}
    for dim, raw in old['entities'].values():
        if 'hagridLayer1' in raw:
            base = n.parse_nbt(raw)
            for body in base.get('Passengers', []):
                key = str(uuid.UUID(bytes=struct.pack('>4i', *body['UUID'])))
                pos = n.List[n.Double](base['Pos'])
                pos[1] = n.Double(pos[1]+1.8)
                positions[key] = pos
    for uid, (dim, raw) in old['entities'].items():
        new_dim, new_raw = report['entities'][uid]
        assert dim == new_dim
        if raw == new_raw:
            continue
        before, after = n.parse_nbt(raw), n.parse_nbt(new_raw)
        if before['id'] == 'minecraft:parrot':
            old_item = before['ArmorItems'][3]
            new_item = after['ArmorItems'][3]
            assert set(new_item) == {'id','count','components'}
            assert new_item['id'] == old_item['id'] == 'minecraft:golden_hoe'
            assert isinstance(new_item['count'], n.Int) and new_item['count'] == old_item['Count']
            c = new_item['components']
            assert set(c) == {'minecraft:damage','minecraft:unbreakable','minecraft:custom_data'}
            assert c['minecraft:unbreakable'].snbt() == '{}' and old_item['tag']['Unbreakable'] == 1
            assert c['minecraft:damage'].snbt() == old_item['tag']['Damage'].snbt()
            fields = c['minecraft:custom_data']
            assert set(fields) == set(old_item['tag']) - {'Damage','Unbreakable'}
            assert all(v.snbt() == old_item['tag'][k].snbt() for k,v in fields.items())
            before['ArmorItems'][3] = new_item
            parrots += 1
        elif 'hagridLayer1' in before.get('Tags', []):
            passenger, = before.pop('Passengers')
            assert 'hagridLayer2' in passenger['Tags']
            bases += 1
        else:
            assert 'hagridLayer2' in before['Tags']
            before['Pos'] = positions[uid]
            bodies += 1
        assert before.snbt() == after.snbt(), uid
    assert (bases,bodies,parrots) == (5,5,4)
    source = json.loads((BASE/'source.json').read_bytes())['containers']
    for pos, raw in old['containers'].items():
        if raw == report['containers'][pos]:
            continue
        before = n.parse_nbt(raw)
        c = before['Items'][0]['components']
        assert set(c.pop('minecraft:enchantments')['levels']) == {'minecraft:sharpness'}
        route = n.parse_nbt(source[pos])['Items'][0]['tag']['Enchantments']
        assert len(route) == 10
        c['minecraft:custom_data'] = n.Compound({'Enchantments':route})
        assert before.snbt() == n.parse_nbt(report['containers'][pos]).snbt(), pos
        routes += 1
    assert routes == 391
    print('verified bases, bodies, parrots, routes', bases, bodies, parrots, routes)


def main():
    if not __debug__:
        raise RuntimeError('Assertions required')
    parser = argparse.ArgumentParser()
    parser.add_argument('name')
    parser.add_argument('--build', action='store_true')
    args = parser.parse_args()
    if not re.fullmatch(r'FlooNetwork-[A-Za-z0-9._-]+',args.name):
        parser.error('Expected FlooNetwork-*')
    world = RUN/args.name
    RUN.mkdir(exist_ok=True)
    if args.build:
        prepare(args.name, output=RUN)
    assert (world/'level.dat').is_file()
    first = manifest(world)
    target = RUN/(args.name+'.sha256')
    lines = ''.join(f'{value}  {key}\n' for key,value in first.items())
    if target.exists():
        assert target.read_text(encoding='utf8') == lines, 'Frozen candidate changed'
    check_world(world, scan(world,args.name,report_dir=RUN))
    assert first == manifest(world), 'World changed during audit'
    if not target.exists():
        with target.open('x',encoding='utf8',newline='\n') as stream:
            stream.write(lines)
    print(len(first), 'files, manifest SHA256', digest(target))


if __name__ == '__main__':
    main()

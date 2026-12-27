"""Audit runtime names and quest dispatch, then optionally prepare a fresh manual test copy."""
import csv
import io
from pathlib import Path
import json
import re
import sys
import shutil
from filecmp import cmp

from stage1 import PACK, OUT
from snbt import read

RUN = OUT / 'stage6'
ROOT = PACK / 'data/hp/function'


def active(path):
    for i, line in enumerate(path.read_text(encoding='utf8').splitlines(), 1):
        if line.strip() and not line.lstrip().startswith('#'):
            yield i, line


def coverage():
    RUN.mkdir(exist_ok=True)
    quests = ROOT / 'quests'
    draw = quests / 'draw_quest.mcfunction'
    folders = {p.name for p in (quests/'quests').iterdir() if p.is_dir()}
    rows = {}
    sources = {}
    for line, cmd in active(draw):
        m = re.search(r'questID=(\d+)\b.*?hp:(?:legacy_optional/)?quests/quests/([^/]+)/([\w/]+)', cmd)
        if m:
            number, name, endpoint = m.groups()
            rows.setdefault(int(number), set()).add(name)
            sources.setdefault(name, []).append((line, endpoint))
    storage = {}
    for i, cmd in active(quests/'set_quest.mcfunction'):
        match = re.search(r'questID=(\d+)\}.*?"quests\.([\w]+)"', cmd)
        if match:
            number, field = match.groups()
            storage[int(number)] = field
            if int(number) not in rows:
                # Storage-only entries do not imply that a dispatch exists.
                folder = re.sub(r'([A-Z])', r'_\1', field).lower()
                rows[int(number)] = {folder}
    assert set(storage) == set(rows) == set(range(1,73))
    available = sorted((quests/'available_quests').rglob('*.mcfunction'))
    edges = {}
    for path in available:
        for i, cmd in active(path):
            for name in re.findall(r'hp:quests/quests/([^/]+)/', cmd):
                edges.setdefault(name, []).append([path.name, i, cmd])
    output = []
    details = {}
    for name in sorted(folders | sources.keys() | edges.keys()):
        ids = [n for n, names in rows.items() if name in names]
        base = quests/'quests'/name
        files = sorted(base.rglob('*.mcfunction'))
        evidence = [[p.relative_to(base).as_posix(), i, cmd] for p in files for i, cmd in active(p)
                    if re.search(r'quest_completed|set_quest|questQueueID|newState|questState=|start_quest', cmd)]
        details[name] = dict(storage=[storage[n] for n in ids],dispatch=sources.get(name, []),
                             available=edges.get(name, []), checks=evidence)
        output.append([','.join(map(str,sorted(ids))),name,len(files),len(edges.get(name, [])),
                       ','.join(str(i) for i,_ in sources.get(name, [])),
                       ','.join(ep for _,ep in sources.get(name, []) if not (base/(ep+'.mcfunction')).exists())
                       if name in sources else 'no_dispatch'])
    output.sort(key=lambda r:int(r[0].split(',')[0]) if r[0] else 999)
    with (RUN/'coverage.csv').open('w',encoding='utf-8-sig',newline='') as out:
        writer = csv.writer(out)
        writer.writerow(['id','quest','files','availability_calls','dispatch_lines','missing','accept','advance','complete','reenter','prerequisites'])
        for row in output:
            writer.writerow(row+['待测']*5)
    # Keep manual observations across rebuilds.
    results = RUN/'manual-results.csv'
    if not results.exists():
        shutil.copyfile(RUN/'coverage.csv',results)
    (RUN/'references.json').write_text(json.dumps(details,ensure_ascii=False,indent=2),encoding='utf8')
    print('folders, ids, rows',len(folders),len(rows),len(output))
    print([r for r in output if r[-1] or not r[0]])


def validate_names():
    styles = {'bold','italic','underlined','obfuscated','strikethrough'}
    count = 0
    def check(value):
        if isinstance(value, dict):
            for k, v in value.items():
                if k in styles:
                    assert isinstance(v, bool), (file,i,k,v)
                check(v)
        elif isinstance(value,list):
            for v in value:
                check(v)
    for file in ROOT.rglob('*.mcfunction'):
        for i, cmd in active(file):
            for m in re.finditer(r'''(?:^|[,{])\s*CustomName:\s*(?=["'])''',cmd):
                raw, _ = read(cmd,m.end())
                obj = json.loads(raw)
                assert isinstance(obj,(str,list,dict)), (file,i)
                check(obj)
                count += 1
    assert count
    print('checked entity names',count)


def restore_paths(dest):
    from world5 import BASE, chunks, update, n
    regions = {}
    for key, raw in json.loads((BASE/'source.json').read_bytes())['containers'].items():
        if not key.startswith('./') or ',0,' not in key or 'minecraft:sharpness' not in raw:
            continue
        block = n.parse_nbt(raw)
        if block['id'] != 'minecraft:dropper' or block['y'] != 0:
            continue
        item = block['Items'][0]
        route = item.get('tag', {}).get('Enchantments', [])
        if item['id'] != 'minecraft:redstone' or item['Slot'] != 0 or len(route) != 10:
            continue
        assert all(e['id'] == 'minecraft:sharpness' for e in route)
        x,z = int(block['x']),int(block['z'])
        region = dest/'region'/f'r.{x//512}.{z//512}.mca'
        offset = 4*((x//16)%32 + 32*((z//16)%32))
        regions.setdefault(region, {}).setdefault(offset,{})[x,0,z] = route
    total = sum(len(v) for group in regions.values() for v in group.values())
    if total != 391:
        raise ValueError(f'Unexpected source waypoint count: {total}')
    for region, group in regions.items():
        for verify in (False, True):
            raw = bytearray(region.read_bytes())
            found = set()
            for offset, start, data in chunks(raw):
                if offset not in group:
                    continue
                root = n.File.parse(io.BytesIO(data))
                for block in root['block_entities']:
                    pos = tuple(int(block[k]) for k in 'xyz')
                    if pos not in group[offset]:
                        continue
                    route = group[offset][pos]
                    item = block['Items'][0]
                    if block['id'] != 'minecraft:dropper' or item['id'] != 'minecraft:redstone' or item['Slot'] != 0:
                        raise ValueError(pos)
                    c = item['components']
                    custom = c.setdefault('minecraft:custom_data', n.Compound())
                    if verify or 'Enchantments' in custom:
                        if custom['Enchantments'].snbt() != route.snbt():
                            raise ValueError(pos)
                    elif set(c['minecraft:enchantments']['levels']) == {'minecraft:sharpness'}:
                        custom['Enchantments'] = route
                        del c['minecraft:enchantments']
                    else:
                        raise ValueError(pos)
                    found.add(pos)
                if not verify:
                    update(raw, offset, start, root)
            if found != set().union(*group.values()):
                raise ValueError(region)
            if not verify:
                region.write_bytes(raw)
    print('verified waypoints', total)


def upgrade_parrot(entity):
    """Some vanilla-upgraded parrots retain legacy armor stacks."""
    from stage5 import n
    if entity.get('id') != 'minecraft:parrot' or 'npc' not in entity.get('Tags', []):
        return False
    armor = entity.get('ArmorItems', [])
    if len(armor) != 4 or 'Count' not in armor[3]:
        return False
    old = armor[3]
    if (set(old) != {'id','Count','tag'} or old['id'] != 'minecraft:golden_hoe'
            or old['Count'] != 1 or old['tag'].get('Unbreakable') != 1):
        raise ValueError(entity['UUID'])
    data = n.Compound(old['tag'])
    del data['Unbreakable']
    components = n.Compound({'minecraft:damage': data.pop('Damage'),
                             'minecraft:unbreakable': n.Compound(),
                             'minecraft:custom_data': data})
    armor[3] = n.Compound({'id': old['id'], 'count': n.Int(1), 'components': components})
    return True


def prepare_entities(dest, fresh=False):
    """Repair both entity layouts before the first load."""
    from world5 import chunks, update, n
    expected = {}
    count = 0
    parrots = 0
    for path in [*(dest/'entities').glob('*.mca'), *(dest/'region').glob('*.mca')]:
        field = 'Entities' if path.parent.name == 'entities' else 'entities'
        raw = bytearray(path.read_bytes())
        changed = False
        for offset, start, data in chunks(raw):
            if b'hagridLayer1' not in data and b'minecraft:parrot' not in data:
                continue
            root = n.File.parse(io.BytesIO(data))
            detached = []
            upgraded = []
            for base in root.get(field, []):
                if upgrade_parrot(base):
                    upgraded.append(base)
                    expected[tuple(base['UUID'])] = base.snbt()
                    parrots += 1
                if 'hagridLayer1' not in base.get('Tags', []):
                    continue
                for body in list(base.get('Passengers', [])):
                    if 'hagridLayer2' not in body.get('Tags', []):
                        continue
                    if body['id'] != 'minecraft:armor_stand' or not body.get('NoGravity'):
                        raise ValueError(path)
                    base['Passengers'].remove(body)
                    body['Pos'] = n.List[n.Double](base['Pos'])
                    body['Pos'][1] = n.Double(base['Pos'][1] + 1.8)
                    expected[tuple(body['UUID'])] = body.snbt()
                    detached.append(body)
                    count += 1
                if 'Passengers' in base and not base['Passengers']:
                    del base['Passengers']
            if detached or upgraded:
                root[field].extend(detached)
                update(raw, offset, start, root)
                changed = True
        if changed:
            path.write_bytes(raw)
            for _, _, data in chunks(path.read_bytes()):
                if b'hagridLayer2' in data or b'minecraft:parrot' in data:
                    for entity in n.File.parse(io.BytesIO(data)).get(field, []):
                        key = tuple(entity.get('UUID', []))
                        if key in expected and expected.pop(key) != entity.snbt():
                            raise ValueError(path)
    if expected or (fresh and (count, parrots) != (5, 4)):
        raise ValueError(('Entity repair mismatch', count, parrots, len(expected)))
    print('verified detached bodies, parrots', count, parrots)


def prepare(name, src=None, output=RUN):
    from stage5 import n
    if not re.fullmatch(r'FlooNetwork-[A-Za-z0-9._-]+',name):
        raise ValueError('Use a new FlooNetwork-* folder name')
    src = (src or OUT / 'stage5/converted/world').resolve()
    dest = output / name
    if dest.resolve().is_relative_to(src):
        raise ValueError(src)
    if not (src/'level.dat').is_file() or not (PACK/'pack.mcmeta').is_file():
        raise FileNotFoundError('Build stages 3 and 5 first')
    if n.load(src/'level.dat')['Data']['DataVersion'] != 3955 or not (src/'datapacks/hp/pack.mcmeta').is_file():
        raise ValueError('Expected a 1.21.1 world with datapacks/hp')
    def ignore(path, names):
        if Path(path) == src:
            return {'session.lock','resources.zip'}
        return {'hp'} if Path(path) == src/'datapacks' else set()
    shutil.copytree(src,dest,ignore=ignore)
    shutil.copytree(PACK,dest/'datapacks/hp')
    for base,target in [(src,dest),(PACK,dest/'datapacks/hp')]:
        for file in base.rglob('*'):
            rel = file.relative_to(base)
            if base == src and (rel.parts[0] in ('session.lock','resources.zip') or rel.parts[:2] == ('datapacks','hp')):
                continue
            if file.is_file():
                assert cmp(file,target/rel,shallow=False), rel
    shutil.copy2(OUT/'resources.zip',dest/'resources.zip')
    assert cmp(OUT/'resources.zip',dest/'resources.zip',shallow=False)
    restore_paths(dest)
    prepare_entities(dest, src == (OUT/'stage5/converted/world').resolve())
    print(dest)


if __name__ == '__main__':
    coverage()
    validate_names()
    if len(sys.argv)>1 and sys.argv[1] != 'coverage':
        prepare(sys.argv[1], Path(sys.argv[2]) if len(sys.argv)>2 else None)

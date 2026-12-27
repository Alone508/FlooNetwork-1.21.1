"""Audit the assembled pack against local vanilla assets and stage 3 commands."""
import hashlib
import io
from PIL import Image
import json
import re
import struct
import sys
from pathlib import Path
from zipfile import ZipFile

from stage1 import OUT, PACK, RUNTIME, save
from stage4 import SOURCE, PREFIX, ZIP


def name(s):
    return s.removeprefix('minecraft:')


def f32(x):
    return struct.unpack('f', struct.pack('f', x))[0]


def check_damage(models):
    items = json.loads((RUNTIME / 'generated/reports/items.json').read_bytes())
    table, normal, skipped = {}, {}, {}
    for key, model in models.items():
        entries = model.get('overrides', [])
        if not entries or not key.startswith('item/'):
            continue
        original = json.loads((SOURCE / PREFIX / 'models' / (key + '.json')).read_bytes())
        assert entries == json.loads(json.dumps(original['overrides']).replace("'", '')), key
        if key == 'item/bow':
            continue
        item = key[5:]
        maximum = items['minecraft:' + item]['components']['minecraft:max_damage']
        rules = [(f32(e['predicate']['damage']), e['predicate']['damaged'], name(e['model'])) for e in entries]
        hits = set()
        rows, ordinary = [], []
        for d in range(maximum + 1):
            ratio = f32(d / maximum)
            hit = next((i for i in reversed(range(len(rules)))
                        if rules[i][0] <= ratio and rules[i][1] <= 0), None)
            rows.append(key if hit is None else rules[hit][2])
            hits.add(hit)
            hit = next((i for i in reversed(range(len(rules)))
                        if rules[i][0] <= ratio and rules[i][1] <= int(d > 0)), None)
            ordinary.append(key if hit is None else rules[hit][2])
            hits.add(hit)
        normal[item] = ordinary
        table[item] = rows
        skipped[item] = [e for i, e in enumerate(entries) if i not in hits]
    save('stage4-damage.json', dict(unbreakable=table, normal=normal, unreachable=skipped))
    assert len(table) == 25 and sum(map(len, table.values())) == 8654
    # At zero the shovel is undamaged. At one and above, later rules take priority.
    assert [e for entries in skipped.values() for e in entries] == [
        {'predicate': {'damaged': 1, 'damage': 0}, 'model': 'item/wooden_shovel'}]
    for item, d, suffix in [('golden_hoe', 32, 'guis/hidden'), ('diamond_axe', 1491, 'tracking_the_letter_from_no_one_1'),
                            ('iron_hoe', 210, 'the_letter_from_no_one_completed'), ('iron_pickaxe', 250, 'marauders_map')]:
        assert table[item][d].endswith(suffix), table[item][d]
    print('items, states, unreachable rules', len(table), sum(map(len, table.values())), sum(map(len, skipped.values())))


def references(obj):
    if isinstance(obj, list):
        for child in obj:
            yield from references(child)
    if isinstance(obj, dict):
        if 'model' in obj:
            yield name(obj['model'])
        for child in obj.values():
            yield from references(child)


def check(client):
    with ZipFile(client) as jar, ZipFile(ZIP) as pack:
        files = set(pack.namelist())
        assert len(files) == len(pack.namelist()) and pack.testzip() is None
        assert json.loads(jar.read('version.json'))['id'] == '1.21.1'
        available = files | set(jar.namelist())
        data = {k: json.loads(pack.read(k)) for k in files if k.endswith(('.json', '.mcmeta'))}
        assert data['pack.mcmeta']['pack']['pack_format'] == 34
        assert all(re.fullmatch('[a-z0-9_./-]+', k) for k in files if k.startswith('assets/'))
        base = PREFIX + 'models/'
        models = {k[len(base):-5]: v for k, v in data.items() if k.startswith(base)}
        parts = data[PREFIX+'blockstates/vine.json']['multipart']
        assert len({tuple(sorted(x['when'].items())) for x in parts}) == 32
        assert all(x['apply']['model'] in models for x in parts)
        meters = [k for k in files if '/gui/sprites/hud/' in k and '_attack_indicator_' in k and k.endswith('.png')]
        assert len(meters) == 5
        for key in meters:
            assert Image.open(io.BytesIO(pack.read(key))).getchannel('A').getbbox() is None
        for suffix in ('', '_left', '_right'):
            faces = models['guis/hide_real_inventory'+suffix]['elements'][0]['faces']
            assert all(f['uv'] == [7,7,9,9] for f in faces.values())
        check_damage(models)
        merged = {k[len(base):-5]: json.loads(jar.read(k)) for k in jar.namelist()
                  if k.startswith(base) and k.endswith('.json')}
        merged.update(models)
        atlas = data[PREFIX + 'atlases/blocks.json']['sources']
        dirs = {'block', 'item'} | {s['source'] for s in atlas if s['type'] == 'directory'}
        singles = {s['resource'] for s in atlas if s['type'] == 'single'}
        for k, v in data.items():
            if '/blockstates/' in k or k.startswith(base):
                for ref in references(v):
                    assert ref in merged, (k, ref)
        missing = set()
        for key in models:
            ref, chain = key, []
            while ref and not ref.startswith('builtin/'):
                assert ref not in chain and ref in merged, (key, ref)
                chain.append(ref)
                ref = name(merged[ref].get('parent', ''))
            slots = {}
            for parent in reversed(chain):
                slots.update(merged[parent].get('textures', {}))
            elements = next((merged[m]['elements'] for m in chain if 'elements' in merged[m]), [])
            refs = list(slots.values()) + ['#' + f['texture'].lstrip('#') for e in elements for f in e['faces'].values()]
            for ref in refs:
                seen = set()
                while ref.startswith('#'):
                    assert ref not in seen, (key, ref)
                    seen.add(ref)
                    if ref[1:] not in slots:
                        missing.add((key, ref))
                        break
                    ref = slots[ref[1:]]
                else:
                    assert PREFIX + 'textures/' + name(ref) + '.png' in available, (key, ref)
                    assert name(ref).split('/')[0] in dirs or name(ref) in singles, (key, ref)
        print('models, unresolved slots', len(models), len(missing), sorted(missing)[:6])
        assert not missing, sorted(missing)
        providers = data[PREFIX + 'font/default.json']['providers']
        assert len(providers) == 30
        chars = set()
        for p in providers:
            if p['type'] == 'bitmap':
                assert PREFIX + 'textures/' + name(p['file']) in available
                chars.update(''.join(p['chars']))
        commands = '\n'.join(f.read_text(encoding='utf8') for f in (PACK / 'data/hp/function').rglob('*.mcfunction'))
        stopped = set(re.findall(r'\bstopsound +\S+ +\S+ +(?:minecraft:)?([a-z0-9._/-]+)', commands))
        commands += '\n' + json.dumps(json.loads((OUT / 'stage3-world.json').read_bytes()), ensure_ascii=False)
        used = set(re.findall(r'[\ue000-\uf8ff]', commands))
        assert not used - chars, ascii(used - chars)
        events = data[PREFIX + 'sounds.json']
        assets = client.parents[2] / 'assets'
        h = json.loads((assets / 'indexes/17.json').read_bytes())['objects']['minecraft/sounds.json']['hash']
        vanilla = json.loads((assets / 'objects' / h[:2] / h).read_bytes())
        for event in events.values():
            for sample in event['sounds']:
                if isinstance(sample, dict):
                    assert isinstance(sample.get('stream', False), bool)
                    sample = sample['name']
                assert PREFIX + 'sounds/' + name(sample) + '.ogg' in files, sample
        oggs = [k for k in files if k.endswith('.ogg')]
        for k in oggs:
            with pack.open(k) as stream:
                header = stream.read(128)
                assert header.startswith(b'OggS') and b'vorbis' in header, k
        played = set(re.findall(r'\bplaysound (?:minecraft:)?([a-z0-9._/-]+) ', commands))
        assert played and stopped and used
        assert not played - events.keys() - vanilla.keys(), played - events.keys() - vanilla.keys()
        print('named stops', len(stopped))
        assert not stopped - events.keys() - vanilla.keys(), stopped - events.keys() - vanilla.keys()
        print('glyphs, events, samples, played', len(used), len(events), len(oggs), len(played))
        print('files, sprites, sha1', len(files), sum('/gui/sprites/' in k for k in files), hashlib.sha1(ZIP.read_bytes()).hexdigest())


if __name__ == '__main__':
    check(Path(sys.argv[1]))

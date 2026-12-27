"""Build the isolated 1.21.1 tree and compare effective vanilla tags."""
import json
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / 'datapacks/hp'
OUT = ROOT / '.migration'
PACK = OUT / 'datapacks/hp'
RUNTIME = OUT / 'runtime'
KINDS = {'functions', 'advancements', 'blocks', 'items', 'fluids', 'entity_types'}
RAYS = {
    'apparate_ray': ('air', 'barrier'),
    'hover_ray': ('barrier', 'stone'),
    'magnet_passthrough': ('air', 'stone'),
    'passthrough': ('air', 'void_air'),
    'passthrough_void_air': ('void_air', 'air'),
}


def save(name, value):
    (OUT / name).write_text(json.dumps(value, ensure_ascii=False, indent=2), encoding='utf8')


def build():
    # Reset only known, unedited Stage 3 tag artifacts before rebuilding the baseline.
    optional = PACK / 'data/hp/tags/function/legacy_optional'
    for path in optional.rglob('*.json'):
        name = path.relative_to(optional).with_suffix('').as_posix()
        if json.loads(path.read_bytes()) == {'values': [{'id': 'hp:' + name, 'required': False}]}:
            path.unlink()
    mapping = {}
    ids = set()
    for path in sorted(SRC.rglob('*')):
        if not path.is_file():
            continue
        rel = path.relative_to(SRC)
        parts = list(rel.parts)
        data = path.read_bytes()
        if rel.name == 'pack.mcmeta':
            meta = json.loads(data)
            meta['pack']['pack_format'] = 48
            # Keep vanilla registries enabled, but suppress lower-pack vanilla
            # advancement definitions (including recipes) as in the source map.
            meta['filter'] = {'block': [{'namespace': 'minecraft', 'path': 'advancement/.*'}]}
            data = json.dumps(meta, indent=2).encode()
        elif rel.suffix == '.txt':
            parts = ['notes', *parts[3:]]
        else:
            index = 3 if parts[2] == 'tags' else 2
            assert parts[index] in KINDS, rel
            parts[index] = parts[index][:-1]
            if rel.suffix in ('.mcfunction', '.json'):
                key = ('/'.join(parts[2:index+1]), parts[1] + ':' +
                       Path(*parts[index+1:]).with_suffix('').as_posix())
                assert key not in ids, key
                ids.add(key)
            if rel.as_posix() == 'data/hp/advancements/quests/root.json':
                try:
                    json.loads(data)
                except json.JSONDecodeError as error:
                    if error.msg != 'Extra data' or data[error.pos:].strip() != b'}':
                        raise
                    data = data[:error.pos]
            if parts[1:4] == ['hp', 'tags', 'block']:
                data = data.replace(b'"minecraft:grass"', b'"minecraft:short_grass"')
                data = data.replace(b'"minecraft:grass_path"', b'"minecraft:dirt_path"')
            if rel.suffix == '.json':
                json.loads(data)
        dest = PACK.joinpath(*parts)
        name = dest.relative_to(PACK).as_posix()
        assert name not in mapping, name
        mapping[name] = rel.as_posix()
        dest.parent.mkdir(parents=True, exist_ok=True)
        if not dest.exists() or dest.read_bytes() != data:
            dest.write_bytes(data)
    actual = {f.relative_to(PACK).as_posix() for f in PACK.rglob('*') if f.is_file()}
    assert actual == mapping.keys(), actual - mapping.keys()
    assert sum(k == 'function' for k, _ in ids) == 2866 and len(ids) == 3194
    assert len(mapping) == 3198
    tick = PACK / 'data/minecraft/tags/function/tick.json'
    assert json.loads(tick.read_bytes())['values'] == ['hp:server_strangeness/loop']
    save('paths.json', mapping)


def tags():
    registry = json.loads((RUNTIME / 'generated/reports/registries.json').read_bytes())
    vanilla = {}
    with zipfile.ZipFile(RUNTIME / 'versions/1.21.1/server-1.21.1.jar') as jar:
        assert json.loads(jar.read('version.json'))['id'] == '1.21.1'
        for name in jar.namelist():
            if name.startswith('data/minecraft/tags/') and name.endswith('.json'):
                vanilla[name] = json.loads(jar.read(name))
    local = {f.relative_to(PACK).as_posix(): json.loads(f.read_bytes())
             for f in (PACK / 'data').glob('*/tags/*/*.json') if f.parent.name != 'function'}

    def expand(name, mode, stack=()):
        assert name not in stack, stack
        kind = name.split('/')[3]
        values = set()
        sources = [vanilla] if mode == 'vanilla' else [vanilla, local] if mode == 'merged' else [local]
        for source in sources:
            if name not in source:
                continue
            obj = source[name]
            if obj.get('replace'):
                values.clear()
            for item in obj['values']:
                member = item if isinstance(item, str) else item['id']
                if member.startswith('#'):
                    ns, tag = member[1:].split(':')
                    child = f'data/{ns}/tags/{kind}/{tag}.json'
                    assert child in vanilla or child in local, child
                    values.update(expand(child, mode, stack + (name,)))
                else:
                    assert member in registry['minecraft:' + kind]['entries'], (name, member)
                    values.add(member)
        return values

    audit = {}
    for name, obj in sorted(local.items()):
        old = expand(name, 'local')
        new = expand(name, 'merged')
        native = expand(name, 'vanilla')
        audit[name] = dict(replace=obj.get('replace', False), values=obj['values'],
                           vanilla_exists=name in vanilla, added_vs_local=sorted(new-old),
                           added_vs_vanilla=sorted(new-native), removed_vs_local=sorted(old-new))
        if '/hp/' in name:
            yes, no = RAYS[Path(name).stem]
            assert 'minecraft:' + yes in new and 'minecraft:' + no not in new, name
    assert len(audit) == 153
    save('tags.json', audit)
    print('tags, missing vanilla counterparts, expanded, replace:',
          len(audit), sum(not a['vanilla_exists'] for a in audit.values()) - 5,
          sum(bool(a['added_vs_local']) for a in audit.values()),
          sum(a['replace'] for a in audit.values()))


if __name__ == '__main__':
    build()
    tags()

"""Inspect both layouts and rewrite verified commands only in the staged world."""
import collections
import gzip
import io
import json
import re
import struct
import sys
import uuid
import zlib

from stage5 import BASE, OUT, n

DIM = ('.', 'DIM-1', 'DIM1')
TARGET = BASE / 'converted/world'


def state(chunk, x, y, z, version):
    sections = chunk.get('sections', chunk.get('Sections'))
    section = next(s for s in sections if s['Y'] == y // 16)
    data = section.get('block_states', section)
    palette = data.get('palette', data.get('Palette'))
    bits = max(4, (len(palette)-1).bit_length())
    i = (y % 16)*256 + (z % 16)*16 + x % 16
    longs = data.get('data', data.get('BlockStates'))
    index = 0 if longs is None else int(longs[i//(64//bits)]) >> (i%(64//bits)*bits) & ((1 << bits)-1)
    if version < 2529 and longs is not None:
        word, shift = divmod(i * bits, 64)
        value = (int(longs[word]) % (1 << 64)) >> shift
        if shift+bits > 64:
            value |= int(longs[word+1]) << (64-shift)
        index = value & ((1 << bits)-1)
    return palette[index].unpack()


def chunks(raw):
    for offset in range(0, 4096, 4):
        start = int.from_bytes(raw[offset:offset+3], 'big') * 4096
        if start:
            end = start + 4 + int.from_bytes(raw[start:start+4], 'big')
            yield offset, start, {1: gzip.decompress, 2: zlib.decompress, 3: bytes}[raw[start+4]](raw[start+5:end])


def update(raw, offset, start, root):
    buf = io.BytesIO()
    root.write(buf)
    compressed = zlib.compress(buf.getvalue())
    record = struct.pack('>IB', len(compressed)+1, 2) + compressed
    size = (len(record)+4095)//4096
    if size > raw[offset+3]:
        start = len(raw)
        assert start % 4096 == 0
        raw[offset:offset+4] = struct.pack('>I', (start//4096)*256+size)
    raw[start:start+size*4096] = record.ljust(size*4096, b'\0')


def scan(world, label, patch=False, report_dir=BASE):
    rows = json.loads((OUT / 'stage3-world.json').read_bytes())
    edits = {(r['source'][0], tuple(r['source'][1][0])): r for r in rows}
    entities, commands, signs, containers, structures = {}, {}, {}, {}, {}
    counts = collections.Counter()

    def visit(e):
        key = str(uuid.UUID(bytes=struct.pack('>4i', *e['UUID']) if 'UUID' in e else
                            struct.pack('>qq', e['UUIDMost'], e['UUIDLeast'])))
        assert key not in entities, key
        entities[key] = [dim, e.snbt()]
        for passenger in e.get('Passengers', []):
            visit(passenger)

    for dim in DIM:
        for kind in ('region', 'entities', 'poi'):
            for path in sorted((world / dim / kind).glob('*.mca')):
                raw = bytearray(path.read_bytes())
                changed = False
                for offset, start, data in chunks(raw):
                    counts[dim + '/' + kind] += 1
                    if kind == 'region' and world == TARGET:
                        assert b'\x03\x00\x0bDataVersion' + struct.pack('>i',3955) in data, (path, offset)
                        counts['light_valid'] += int(b'\x01\x00\x09isLightOn\x01' in data)
                    if kind == 'poi':
                        continue
                    if kind == 'region' and not re.search(
                            rb'(?:Entities|entities)\x0a(?!\x00\x00\x00\x00)', data):
                        continue
                    root = n.File.parse(io.BytesIO(data))
                    c = root.get('Level', root)
                    for e in c.get('Entities', c.get('entities', [])):
                        visit(e)
                    dirty = False
                    for b in c.get('TileEntities', c.get('block_entities', [])):
                        pos = tuple(int(b[k]) for k in 'xyz')
                        key = dim + '/' + ','.join(map(str, pos))
                        if 'Command' in b:
                            if patch and b['Command'].strip():
                                r = edits.pop((path.relative_to(world).as_posix(), pos))
                                assert b['Command'] == r['original'], (pos, b['Command'], r)
                                if b['Command'].lstrip('/') != r['command'].lstrip('/'):
                                    b['Command'] = n.String(r['command'])
                                    counts['patched'] += 1
                                    dirty = True
                            commands[key] = [state(c, *pos, root['DataVersion']), str(b['Command']),
                                             *[int(b.get(k, 0)) for k in ('auto', 'powered', 'conditionMet')]]
                        if 'sign' in b['id']:
                            signs[key] = b.snbt()
                        if 'Items' in b and b['Items']:
                            containers[key] = b.snbt()
                        if 'structure_block' in b['id']:
                            structures[key] = str(b.get('name'))
                    if dirty:
                        update(raw, offset, start, root)
                        changed = True
                if changed:
                    assert world == TARGET
                    temp = path.with_suffix('.tmp')
                    temp.write_bytes(raw)
                    temp.replace(path)
    if patch:
        assert not edits, len(edits)
    groups = dict(entities=entities, commands=commands, signs=signs, containers=containers, structures=structures)
    report = dict(counts=counts, **groups)
    (report_dir / (label+'.json')).write_text(json.dumps(report, ensure_ascii=False), encoding='utf8')
    print(counts, {k:len(v) for k,v in groups.items()}, flush=True)
    return report


if __name__ == '__main__':
    if sys.argv[1] == 'source':
        scan(BASE / 'snapshot', 'source')
    elif sys.argv[1] == 'patch':
        scan(TARGET, 'converted', True)
    elif sys.argv[1] == 'verify':
        scan(TARGET, 'converted')
    else:
        raise SystemExit('Use source, patch or verify')

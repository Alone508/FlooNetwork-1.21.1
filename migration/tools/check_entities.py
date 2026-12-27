"""Read the source region entities and reconcile UUID literals before world conversion."""
import gzip
import re
import struct
import uuid
import zlib
from collections import Counter

from references import nbt
from stage1 import ROOT, SRC, save

IDENT = re.compile(r'(?<![\w-])[0-9a-f]{1,8}(?:-[0-9a-f]{1,4}){3}-[0-9a-f]{1,12}(?![\w-])', re.I)


def canonical(text):
    return str(uuid.UUID(''.join(n.zfill(size) for n, size in zip(text.split('-'), (8, 4, 4, 4, 12)))))


def references():
    found = Counter()
    generated = set()
    for file in SRC.rglob('*.mcfunction'):
        for line in file.read_text(encoding='utf8').splitlines():
            if line.lstrip().startswith('#'):
                continue
            found.update(IDENT.findall(line))
            if 'summon ' in line:
                for values in re.findall(r'\bUUID:\s*\[I;([-\d, ]+)\]', line):
                    ids = [int(x) for x in values.split(',')]
                    generated.add(str(uuid.UUID(bytes=struct.pack('>4i', *ids))))
    return found, generated


def entities():
    counts = Counter()

    def register(entity):
        if entity.get('UUID'):
            counts[str(uuid.UUID(entity['UUID']))] += 1
        for passenger in entity.get('Passengers', []):
            register(passenger)

    for dim in ('.', 'DIM-1', 'DIM1'):
        for file in (ROOT / dim / 'region').glob('*.mca'):
            raw = file.read_bytes()
            for offset in range(0, 4096, 4):
                start = int.from_bytes(raw[offset:offset+3], 'big') * 4096
                if not start:
                    continue
                end = start + 4 + int.from_bytes(raw[start:start+4], 'big')
                chunk = {1: gzip.decompress, 2: zlib.decompress, 3: bytes}[raw[start+4]](raw[start+5:end])
                if b'\x0b\x00\x04UUID' not in chunk:
                    continue
                for entity in nbt(chunk, keep_ids=True)['Level'].get('Entities', []):
                    register(entity)
    return counts


if __name__ == '__main__':
    found, generated = references()
    counts = entities()
    rows = {k: dict(canonical=canonical(k), calls=v, entities=counts[canonical(k)],
                    summon_candidate=canonical(k) in generated) for k, v in found.items()}
    duplicates = {k: v for k, v in counts.items() if v > 1}
    save('stage3-entities.json', dict(references=rows, duplicates=duplicates))
    print(sum(counts.values()), len(duplicates), Counter(r['entities'] for r in rows.values()))
    print('Without a saved entity or summon candidate:',
          sum(not r['entities'] and not r['summon_candidate'] for r in rows.values()))
    print({k: rows[k] for k in ('0-0-3-0-7', '0-0-5-0-1', '0-0-6-0-9')})

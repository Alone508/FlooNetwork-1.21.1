"""Index source references without opening the save in Minecraft (Python 3.11)."""
import gzip
import io
import json
import re
import struct
import zlib
from collections import Counter

from stage1 import ROOT, OUT, SRC, save


def nbt(data, keep_ids=False):
    """Read Java NBT. Skip numeric arrays, which do not contain command text."""
    read = io.BytesIO(data).read

    def number(fmt):
        return struct.unpack('>' + fmt, read(struct.calcsize('>' + fmt)))[0]

    def string():
        raw = read(number('H')).replace(b'\xc0\x80', b'\0')
        return raw.decode('utf8', 'surrogatepass').encode('utf-16', 'surrogatepass').decode('utf-16', 'replace')

    def value(kind):
        if kind == 10:
            result = {}
            while child := number('B'):
                key = string()
                result[key] = value(child)
            return result
        if kind == 9:
            child = number('B')
            return [value(child) for _ in range(number('i'))]
        if kind == 8:
            return string()
        if kind in (7, 11, 12):
            length = number('i')
            if keep_ids and kind == 11 and length == 4:
                return read(16).hex()
            read(length * {7: 1, 11: 4, 12: 8}[kind])
            return None
        return number(' bhiqfd'[kind])

    assert number('B') == 10
    string()
    return value(10)


PATTERNS = {
    'function': r'\bfunction\s+(#?[\w:./-]+)',
    'tag': r'(?<!\w)#((?:hp|minecraft):[\w./-]+)',
    'advancement': r'\b(?:only|from|through|until)\s+(hp:[\w./-]+)',
    'sound': r'\bplaysound\s+([\w:./-]+)',
    'uuid': r'(?<![\w-])([0-9a-fA-F]{1,8}(?:-[0-9a-fA-F]{1,4}){3}-[0-9a-fA-F]{1,12})(?![\w-])',
    'xyz': r'(?<![\w.~^])(-?\d+(?:\.\d+)? +-?\d+(?:\.\d+)? +-?\d+(?:\.\d+)?)(?![\w.])',
    'structure': r'\b((?:minecraft:)?(?:cos|ror)\d+)\b',
    'click': r'((?:run_command|suggest_command))',
    'embedded': r'\b(Command|BlockEntityTag|SpawnData|pages|Text[1-4])\b',
}
MATCH = re.compile('|'.join(f'(?P<{k}>{v})' for k, v in PATTERNS.items()))
COUNTS = Counter()


def scan(file, location, text, context):
    refs = []
    for m in MATCH.finditer(text):
        rule = m.lastgroup
        target = m.group(MATCH.groupindex[rule] + 1)
        refs.append((rule, target))
    if context in ('model', 'blockstate', 'advancement'):
        for key, target in re.findall(r'"(parent|model)"\s*:\s*"([^"]+)"', text):
            refs.append((context + '.' + key, target))
    if context == 'tag':
        refs.extend(('member', x) for x in re.findall(r'"(#?[\w.-]+:[\w./-]+)"', text))
    if context == 'structure_block':
        refs.append(('structure', text))
    if refs or context in ('Command', 'pages', 'SpawnData', 'Text1', 'Text2', 'Text3', 'Text4'):
        COUNTS.update(k for k, _ in refs)
        COUNTS['rows'] += 1
        row = dict(source=file.relative_to(ROOT).as_posix(), location=location,
                   context=context, original=text, references=refs, review='pending')
        stream.write(json.dumps(row, ensure_ascii=False) + '\n')


def walk(file, obj, pos, path='', context='nbt'):
    if isinstance(obj, dict):
        pos = obj.get('Pos', obj.get('pos', pos))
        if all(k in obj for k in 'xyz'):
            pos = [obj[k] for k in 'xyz']
        for k, v in obj.items():
            kind = k if k in ('Command', 'pages', 'SpawnData', 'Text1', 'Text2', 'Text3', 'Text4') else context
            if k == 'name' and obj.get('id') == 'minecraft:structure_block':
                kind = 'structure_block'
            walk(file, v, pos, path + '.' + k, kind)
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            walk(file, v, pos, f'{path}[{i}]', context)
    elif isinstance(obj, str):
        scan(file, [pos, path], obj, context)


def world():
    for file in sorted((ROOT / 'generated').rglob('*.nbt')):
        COUNTS['templates'] += 1
        if not file.stat().st_size:
            COUNTS['empty_templates'] += 1
            scan(file, None, file.stem, 'empty_template')
            continue
        walk(file, nbt(gzip.decompress(file.read_bytes())), None)
    for dim in ('.', 'DIM-1', 'DIM1'):
        for file in sorted((ROOT / dim / 'region').glob('*.mca')):
            raw = file.read_bytes()
            for offset in range(0, 4096, 4):
                start = int.from_bytes(raw[offset:offset+3], 'big') * 4096
                if not start:
                    continue
                COUNTS['chunks'] += 1
                end = start + 4 + int.from_bytes(raw[start:start+4], 'big')
                chunk = {1: gzip.decompress, 2: zlib.decompress, 3: bytes}[raw[start+4]](raw[start+5:end])
                if not any(key in chunk for key in (b'Command', b'Text1', b'Text2', b'Text3', b'Text4',
                                                     b'pages', b'SpawnData', b'structure_block', b'clickEvent',
                                                     b'hp:', b'function ')):
                    continue
                level = nbt(chunk)['Level']
                for key in ('Entities', 'TileEntities'):
                    walk(file, level.get(key, []), [level['xPos'], level['zPos']], key)


def files():
    for base, default in [(SRC, 'function'), (ROOT / 'resources/assets/minecraft/models', 'model'),
                          (ROOT / 'resources/assets/minecraft/blockstates', 'blockstate')]:
        for file in sorted(base.rglob('*')):
            if file.suffix not in ('.mcfunction', '.json'):
                continue
            context = default
            if base == SRC and file.suffix == '.json':
                context = 'tag' if 'tags' in file.parts else 'advancement'
            for i, line in enumerate(file.read_text(encoding='utf-8-sig').splitlines(), 1):
                if not line.strip() or line.lstrip().startswith('#'):
                    continue
                scan(file, i, line, context)


if __name__ == '__main__':
    OUT.mkdir(exist_ok=True)
    with gzip.open(OUT / 'references.jsonl.gz', 'wt', encoding='utf8', compresslevel=2) as stream:
        world()
        files()
    save('counts.json', COUNTS)
    print(COUNTS)

"""Small SNBT reader for the map's compounds. Preserve numeric types and typed arrays."""
import json
import re


class Raw(str):
    """Unquoted scalar or typed numeric array."""


TOKEN = re.compile(r'''\s*("(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\[[BIL];[^\]]*\]|[\w.+-]+|.)''')


def read(text, offset=0):
    tokens = TOKEN.finditer(text, offset)

    def decode(s):
        if s[0] in ('"', "'"):
            return re.sub(r'\\(.)', r'\1', s[1:-1])
        return Raw(s)

    def value(token):
        if token not in ('{', '['):
            return decode(token)
        obj = {} if token == '{' else []
        end = '}' if token == '{' else ']'
        key = next(tokens)[1]
        while key != end:
            if token == '{':
                if next(tokens)[1] != ':':
                    raise ValueError(f'expected colon after {key}')
                obj[str(decode(key))] = value(next(tokens)[1])
            else:
                obj.append(value(key))
            key = next(tokens)[1]
            if key == ',':
                key = next(tokens)[1]
            elif key != end:
                raise ValueError(f'expected {end}, got {key}')
        return obj

    try:
        result = value(next(tokens)[1])
        rest = next(tokens, None)
        return result, rest.start() if rest else len(text)
    except StopIteration as exc:
        raise ValueError('incomplete compound') from exc


def dump(obj):
    if isinstance(obj, Raw):
        return str(obj)
    if isinstance(obj, dict):
        return '{' + ','.join((k if re.fullmatch(r'[\w.+-]+', k) else dump(k)) +
                              ':' + dump(v) for k, v in obj.items()) + '}'
    if isinstance(obj, list):
        return '[' + ','.join(map(dump, obj)) + ']'
    return json.dumps(obj, ensure_ascii=False)


def number(n):
    return int(float(str(n).rstrip('bBsSlLdDfF')))

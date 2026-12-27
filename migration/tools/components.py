"""Convert legacy item stacks, entity data and block entities for the 1.21.1 pack."""
import json
import re
import struct
import uuid
from collections import Counter

from snbt import dump, number
from stage1 import RUNTIME

ITEMS = json.loads((RUNTIME / 'generated/reports/items.json').read_bytes())
EFFECTS = {5: 'strength', 8: 'jump_boost', 11: 'resistance', 13: 'water_breathing',
           14: 'invisibility', 22: 'absorption', 26: 'luck', 28: 'slow_falling'}
STATS = Counter()


def mc(name):
    return str(name) if ':' in name else 'minecraft:' + name


def attribute(name):
    return mc(re.sub('[A-Z]', lambda m: '_' + m[0].lower(), name))


def modifier(source):
    parts = [int(x) for x in source['UUID'][3:-1].split(',')]
    ident = uuid.UUID(bytes=struct.pack('>4i', *parts))
    result = dict(id=mc(str(ident)), amount=source['Amount'],
                  operation=['add_value', 'add_multiplied_base', 'add_multiplied_total'][number(source['Operation'])])
    if 'Slot' in source:
        result['slot'] = source['Slot']
    if 'AttributeName' in source:
        result['type'] = attribute(source['AttributeName'])
    return result


def components(item, data, command, predicate=False):
    data = dict(data)
    defaults = ITEMS.get(item, {}).get('components', {})
    flags = number(data.pop('HideFlags', 0))
    assert flags in (0, 63)
    result = {}
    if 'Damage' in data:
        damage = number(data.pop('Damage'))
        if damage or 'minecraft:max_damage' in defaults or predicate:
            result['damage'] = damage
    if number(data.pop('Unbreakable', 0)):
        result['unbreakable'] = {'show_in_tooltip': False} if flags else {}
    display = data.pop('display', {})
    for old, new in [('Name', 'custom_name'), ('Lore', 'lore'), ('color', 'dyed_color')]:
        if old in display:
            field = display.pop(old)
            if old == 'Lore':
                field = [line if line.startswith(('{', '[', '"')) else dump(line) for line in field]
            result[new] = field
    assert not display, display
    if 'AttributeModifiers' in data:
        result['attribute_modifiers'] = {'modifiers': [modifier(x) for x in data.pop('AttributeModifiers')]}
    if flags:
        result['hide_additional_tooltip'] = {}
        result['enchantments'] = {'levels': {}, 'show_in_tooltip': False}
        attrs = result.get('attribute_modifiers', defaults.get('minecraft:attribute_modifiers', {'modifiers': []}))
        result['attribute_modifiers'] = dict(attrs, show_in_tooltip=False)
    if 'ench' in data:
        data.pop('ench')
        result['enchantment_glint_override'] = True
    if 'EntityTag' in data:
        payload = data.pop('EntityTag')
        payload.setdefault('id', item.removesuffix('_spawn_egg'))
        result['entity_data'] = upgrade(payload, command)
    if 'BlockEntityTag' in data:
        result['block_entity_data'] = dict(upgrade(data.pop('BlockEntityTag'), command), id=item)
    if 'pages' in data:
        pages = [text_json(page, command) for page in data.pop('pages')]
        result['written_book_content'] = dict(pages=pages, title=data.pop('title'),
                                              author=data.pop('author'), generation=number(data.pop('generation', 0)))
    if 'Fireworks' in data:
        fireworks = data.pop('Fireworks')
        explosions = []
        for exp in fireworks['Explosions']:
            explosions.append(dict(shape=['small_ball', 'large_ball', 'star', 'creeper', 'burst'][number(exp['Type'])],
                                   has_twinkle=exp.get('Flicker', False), has_trail=exp.get('Trail', False),
                                   colors=exp['Colors']))
        result['fireworks'] = dict(flight_duration=number(fireworks.get('Flight', 0)), explosions=explosions)
    # NPC path data intentionally retains ordered duplicate Enchantments in custom_data.
    if data:
        result['custom_data'] = data
    return {mc(key): val for key, val in result.items()}


def text_json(text, command):
    def visit(value):
        if isinstance(value, list):
            for entry in value:
                visit(entry)
        elif isinstance(value, dict):
            if value.get('color') == 'reset':
                del value['color']
                for style in ('bold', 'italic', 'underlined', 'strikethrough', 'obfuscated'):
                    value.setdefault(style, False)
            click = value.get('clickEvent', {})
            if click.get('action') in ('run_command', 'suggest_command'):
                raw = click['value']
                click['value'] = '/' + command(raw.lstrip('/'), 'click')
            hover = value.get('hoverEvent', {})
            if hover.get('action') == 'show_text' and 'value' in hover:
                hover['contents'] = hover.pop('value')
            for entry in value.values():
                visit(entry)
    obj = json.loads(text)
    visit(obj)
    return json.dumps(obj, ensure_ascii=False, separators=(',', ':'))


def stack(obj, command, predicate=False):
    if not obj:
        return {}
    result = {}
    if 'id' in obj:
        item = mc(obj['id'])
        result['id'] = {'minecraft:gold_hoe': 'minecraft:golden_hoe',
                        'minecraft:rose_red': 'minecraft:red_dye',
                        'minecraft:cactus_green': 'minecraft:green_dye'}.get(item, item)
        if not predicate:
            assert result['id'] in ITEMS, item
    if 'Count' in obj:
        result['count'] = number(obj['Count'])
    if 'Slot' in obj:
        result['Slot'] = obj['Slot']
    tag = {k: v for k, v in obj.items() if k not in ('id', 'Count', 'Slot', 'tag')}
    tag.update(obj.get('tag', {}))
    if tag:
        parts = components(result.get('id', ''), tag, command, predicate)
        if predicate:
            # Serialized stacks omit defaults and normalize display JSON. Match stable discriminators.
            parts = {k: v for k, v in parts.items() if k in ('minecraft:damage', 'minecraft:custom_data',
                                                             'minecraft:dyed_color', 'minecraft:enchantment_glint_override')}
            if 'minecraft:dyed_color' in parts:
                parts['minecraft:dyed_color'] = {'rgb': parts['minecraft:dyed_color']}
        if parts:
            result['components'] = parts
    return result


def upgrade(obj, command, predicate=False):
    if isinstance(obj, list):
        return [upgrade(x, command, predicate) for x in obj]
    if not isinstance(obj, dict):
        return obj
    result = {}
    for key, value in obj.items():
        if key in ('HandItems', 'ArmorItems', 'Inventory', 'Items'):
            result[key] = [stack(x, command, predicate) for x in value]
        elif key in ('Item', 'FireworksItem') and isinstance(value, dict):
            result[key] = stack(value, command, predicate)
        elif key == 'Attributes':
            attrs = []
            for entry in value:
                attr = {'id': attribute(entry['Name']), 'base': entry['Base']}
                if 'Modifiers' in entry:
                    attr['modifiers'] = [modifier(x) for x in entry['Modifiers']]
                attrs.append(attr)
            result['attributes'] = attrs
        elif key == 'ActiveEffects':
            effects = []
            for entry in value:
                effect = {'id': mc(EFFECTS[number(entry['Id'])])}
                for old, new in [('Amplifier', 'amplifier'), ('Duration', 'duration'), ('Ambient', 'ambient'),
                                 ('ShowParticles', 'show_particles'), ('ShowIcon', 'show_icon')]:
                    if old in entry:
                        effect[new] = entry[old]
                effects.append(effect)
            result['active_effects'] = effects
        elif key == 'Command' and value:
            result[key] = command(value.lstrip('/'), 'block')
        elif key == 'Particle':
            assert value in ('block air', 'ambient_entity_effect')
            # Invisible distance probes and chunk markers, including removed ambient_entity_effect.
            result['Particle'] = {'type': 'minecraft:block', 'block_state': {'Name': 'minecraft:air'}}
        elif key == 'SpawnData':
            result[key] = {'entity': upgrade(value, command)}
        elif key == 'SpawnPotentials':
            result[key] = [dict(weight=e['Weight'], data={'entity': upgrade(e['Entity'], command)}) for e in value]
        elif key == 'Text1':
            result['front_text'] = {'messages': [obj['Text' + str(i)] for i in range(1, 5)]}
        elif key not in ('Text2', 'Text3', 'Text4'):
            result[key] = upgrade(value, command, predicate)
    return result

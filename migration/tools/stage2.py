"""Apply only the reviewed first-letter slice to the generated stage 1 pack."""
import json
import re

from stage1 import PACK, RUNTIME, build, tags

BASE = PACK / 'data/hp'
LETTER = 'quests/quests/the_letter_from_no_one/function'
DRAW = 'draw_hotbar/draw_hogwarts_letter'
LUMOS = 'spells/spell/lumos_screenfade'
ICON = 'the_letter_from_noone_completed'
FUNCTIONS = [LETTER, DRAW, LUMOS, 'input/input', 'misc/reset_player',
             'inventory/read_inventory', 'inventory/read_inventory_junk',
             'inventory/give_player_item', 'inventory/reset_restore_chest_items',
             'inventory/reset_store_chest_items', 'quests/set_quest',
             'quests/read_quests', 'quests/check_quest_availability']
HEAD = 'ArmorItems[3].components."minecraft:custom_data".'
MOD = ('AttributeModifiers:[{AttributeName:"generic.attack_speed",Name:"generic.attack_speed",'
       'Amount:-99999,Operation:0,UUID:[I;1997641946,856640959,-1199930564,-1073699668]}]')
MOD_ID = 'minecraft:771198da-330f-4dbf-b87a-833cc000a4ac'
OFFHAND = re.compile(r',nbt=!\{Inventory:\[\{Slot:-106b,id:"(minecraft:\w+)",tag:\{Damage:(\d+)\}\}\]\}')
NAME = re.compile(r'display:\{Name:("(?:\\.|[^"\\])*")\},')


def convert_item(stack, registry):
    item, raw = stack.split('{', 1)
    assert raw.endswith('}')
    display = NAME.match(raw)
    fields = raw[display.end() if display else 0:-1].replace(MOD, 'speed:1').split(',')
    values = dict(field.split(':', 1) for field in fields)
    assert len(fields) == len(values)
    damage = int(values.pop('Damage'))
    defaults = registry[item]['components']
    assert 0 <= damage <= defaults['minecraft:max_damage']
    flags = int(values.pop('HideFlags', '0'))
    assert flags in (0, 63) and values.get('Unbreakable') in ('1', '1b')
    del values['Unbreakable']
    parts = {'damage': str(damage), 'unbreakable': '{}'}
    if display:
        parts['custom_name'] = display[1]
    if flags:
        parts.update(unbreakable='{show_in_tooltip:false}', hide_additional_tooltip='{}',
                     enchantments='{levels:{},show_in_tooltip:false}')
        attrs = dict(defaults['minecraft:attribute_modifiers'], show_in_tooltip=False)
        if values.pop('speed', None):
            attrs['modifiers'] = [dict(id=MOD_ID, type='minecraft:generic.attack_speed',
                                       amount=-99999, operation='add_value')]
        parts['attribute_modifiers'] = json.dumps(attrs, separators=(',', ':'))
    assert values and all(k in ('qDetect', 'fDetect') and v == '1b' for k, v in values.items()), stack
    parts['custom_data'] = '{' + ','.join(k + ':1b' for k in values) + '}'
    return item + '[' + ','.join('minecraft:' + k + '=' + v for k, v in parts.items()) + ']'


def convert(line, registry):
    if line.lstrip().startswith('#'):
        return line
    if line == 'scoreboard players set @s manaDelayDisplay':
        return line + ' 0'  # Incomplete reset command prevents loading the holder initializer.
    line = line.replace('ArmorItems[3].tag.', HEAD)
    if 'quests.theLetterFromNoOne:' in line:
        start = 'Count: 1b, tag: {'
        assert line.count(start) == 1 and line.endswith('}}]}')
        line = line[:-4].replace(start, 'count:1,components:{"minecraft:custom_data":{') + '}}}]}'
    for key in ('fDetect', 'altFDetect'):
        line = line.replace('Slot:-106b,tag:{' + key + ':1b}}',
                            'Slot:-106b,components:{"minecraft:custom_data":{' + key + ':1b}}}')
    if 'replaceitem entity' not in line:
        return line
    off = OFFHAND.search(line)
    if off:
        check = f'unless items entity @s weapon.offhand {off[1]}[minecraft:damage={off[2]}]'
        line = OFFHAND.sub('', line)
        if line.startswith('replaceitem'):
            line = 'execute ' + check + ' run ' + line
        else:
            line = line.replace(' run replaceitem', ' ' + check + ' run replaceitem')
    prefix, stack = line.rsplit(' minecraft:', 1)
    return prefix.replace('replaceitem entity', 'item replace entity') + ' with ' + convert_item(
        'minecraft:' + stack.strip(), registry)


def special_samples():
    """Isolate editor formats until existing world data has a conversion path."""
    root = BASE / 'function'
    npc = (root / 'npc/edit_path_setup.mcfunction').read_text(encoding='utf8').splitlines()[1]
    assert npc.count('{lvl:0,id:"minecraft:sharpness"}') == 10
    dropper = npc.replace('Count:1b,tag:{Enchantments:', 'count:1,components:{"minecraft:custom_data":{Enchantments:')
    dropper = dropper.replace('],display:{Name:', ']},"minecraft:custom_name":').replace('"}}}]}', '"}}]}')
    editor = (root / 'creation_tools/edit_gameplay.mcfunction').read_text(encoding='utf8')
    if 'minecraft:block_entity_data=' in editor:
        from snbt import read
        line = next(s for s in editor.splitlines() if 'minecraft:block_entity_data=' in s)
        block = line.split(' with ', 1)[1]
        payload, _ = read(block.split('minecraft:block_entity_data=', 1)[1])
        return npc, block, payload['Command']
    statue = next(line for line in editor.splitlines() if 'BlockEntityTag' in line)
    command = json.loads(statue.split('Command: ')[1][:-2])
    command = command.replace('"SpawnData":{', '"SpawnData":{entity:{').replace(',"RequiredPlayerRange"', '},"RequiredPlayerRange"')
    command = command.replace('"Count":1,"tag":{"Unbreakable":1,"Damage":1552}',
                              'count:1,components:{"minecraft:unbreakable":{},"minecraft:damage":1552}')
    assert 'entity:{' in command and 'minecraft:damage' in command
    block = ('minecraft:command_block[minecraft:custom_name=' + NAME.search(statue)[1] +
             ',minecraft:block_entity_data={id:"minecraft:command_block",conditionMet:1b,auto:1b,powered:0b,Command:' +
             json.dumps(command) + '}]')
    return dropper, block, command


def migrate():
    registry = json.loads((RUNTIME / 'generated/reports/items.json').read_bytes())
    for name in FUNCTIONS:
        path = BASE / 'function' / (name + '.mcfunction')
        lines = path.read_text(encoding='utf8').splitlines()
        result = '\n'.join(convert(line, registry) for line in lines)
        for line in result.splitlines():
            if not line.lstrip().startswith('#'):
                assert not re.search(r'ArmorItems\[3\]\.tag|Count:|tag:\{|Damage:|replaceitem', line), line
        path.write_text(result + '\n', encoding='utf8', newline='\n')
    path = BASE / 'advancement/quests' / (ICON + '.json')
    doc = json.loads(path.read_bytes())
    icon = doc['display']['icon']
    assert icon == {'item': 'minecraft:iron_hoe', 'nbt': '{HideFlags:63,Damage:210,Unbreakable:1b,qDetect:1b}'}
    attrs = registry[icon['item']]['components']['minecraft:attribute_modifiers']
    doc['display']['icon'] = {'id': icon['item'], 'components': {
        'minecraft:damage': 210, 'minecraft:unbreakable': {'show_in_tooltip': False},
        'minecraft:attribute_modifiers': dict(attrs, show_in_tooltip=False),
        'minecraft:hide_additional_tooltip': {}, 'minecraft:custom_data': {'qDetect': True},
        'minecraft:enchantments': {'levels': {}, 'show_in_tooltip': False}}}
    path.write_text(json.dumps(doc, indent=2) + '\n', encoding='utf8')


if __name__ == '__main__':
    build()
    tags()
    migrate()

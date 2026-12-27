"""Rebuild all 1.21.1 functions and advancements from the immutable stage 1 inputs."""
import gzip
import json
import re
from collections import Counter

from components import EFFECTS, components, mc, text_json, upgrade
from snbt import dump, read
from stage1 import OUT, PACK, build, save, tags

BASE = PACK / 'data/hp'
DYNAMIC = []
CHANGES = {}
ALIASES = {
    'misc/update_bossbar': 'misc/update_bossbars',
    'npc/update_npcs': 'npc/update_npc',
    'new_conversation/npc_fail_safe': 'conversation/npc_fail_safe',
    'quests/quests/key_creature': 'quests/quests/challenge_chambers/key_creature',
    'entity_culling/hogsmeade/hogsmeade4/ghogsmeade4_remove': 'entity_culling/hogsmeade/hogsmeade4/hogsmeade4_remove',
    'creatures/blubber_work/blubber_worm_death': 'creatures/flubberworm/flubberworm_death',
    'creatures/blubber_worm/blubber_worm_death': 'creatures/flubberworm/flubberworm_death',
}
# The 1.16.5 distribution has calls but no implementation for these IDs.
OPTIONAL = {
    'conversation/conv/' + name for name in ('sirius', 'voldemort', 'muggle_store_2', 'narcissa_malfoy')
} | {
    f'quests/quests/{name}/{entry}' for name in ('unfriendly_competition', 'bubotuber_burglary')
    for entry in ('draw', 'function_wrapper')
} | {
    'creation_tools/delete_alohomora_door', 'creatures/bear/bear_death', 'creatures/wolf/wolf_death',
    'draw_hotbar/draw_marauders_map', 'animation/quest_icon_question', 'ambience/global_ambience',
    'spells/spell/in_lumos',
}


def target(match):
    name = match[1]
    if name in OPTIONAL:
        return 'function #hp:legacy_optional/' + name
    return 'function hp:' + ALIASES.get(name, name)
ITEM = re.compile(r'\b(replaceitem entity (\S+ \S+)|give (@\S+)) ([\w:]+)(?=\{| |$)')
PAYLOAD = re.compile(r'(?P<predicate>nbt=!?)(?=\{)|(?:(?<= )|(?<=\])|(?<=spawner)|(?<=dropper)|(?<=chest)|(?<=command_block))(?=\{)')
OLD_PATH = re.compile(r'((?:ArmorItems|HandItems|Items)\[\d+\])\.tag\.(Damage\b)?')
DUST = re.compile(r'particle minecraft:dust (\S+) (\S+) (\S+) (\S+) ')
BLOCK = re.compile(r'particle minecraft:(block|falling_dust) (\S+) ')
ZERO = re.compile(r',nbt=!\{Inventory:\[\{Slot:-106b,id:"minecraft:carrot_on_a_stick",tag:\{Damage:0\}\}\]\}\]')
TIMER = re.compile(r'execute as @s\[scores=\{tmp=(\d+)\}\] store result score @s (\w+) run data get entity @s ActiveEffects\[(\d+)\].Duration')


def path(match):
    return match[1] + '.components.' + ('"minecraft:damage"' if match[2] else '"minecraft:custom_data".')


def custom_name(line):
    # Entity names are decoded at runtime, after the SNBT string is unescaped.
    line = line.replace('CustomNameVisible:0b,CustomName:""', r'CustomNameVisible:0b,CustomName:"{\"text\":\"\"}"')
    return re.sub(r'(\\"(?:italic|bold|underlined|strikethrough|obfuscated)\\"\s*:\s*)\\"(true|false)\\"',
                  r'\1\2', line)


def command(line, context='source'):
    if context != 'source':
        converted = command(line)
        DYNAMIC.append(dict(source=location, kind=context, original=line, command=converted))
        return converted
    if not line or line.startswith('#'):
        return line
    if line == 'scoreboard players set @s manaDelayDisplay':
        return line + ' 0'
    if 'ActiveEffects[' in line:
        if line.endswith('.Id'):
            return ''  # Paired numeric check is now a resource ID lookup.
        m = TIMER.fullmatch(line)
        assert m, line
        return (f'execute if data entity @s active_effects[{{id:"minecraft:{EFFECTS[int(m[1])]}"}}] '
                f'store result score @s {m[2]} run data get entity @s active_effects[{{id:"minecraft:{EFFECTS[int(m[1])]}"}}].duration') if m[3] == '0' else ''
    if line == 'execute':
        return '# Incomplete legacy execute (no subcommand)'
    line = line.replace('Damage:stone_hoe', 'Damage:128')  # npc/heads/mcgonagall, 128/132
    line = line.replace('fill 66471 42 956 6471 45 957 air', 'fill 6471 42 956 6471 45 957 air')
    line = line.replace('particle depthsuspend ', 'particle minecraft:mycelium ')
    line = line.replace('@p[x=2868.5,y=61,z=-5,r=1]', '@p[x=2868.5,y=61,z=-5,distance=..1]')
    line = re.sub(r'scoreboard players set (tmp[23]|invisCapeAnim|flyingBroomID|questTimer) (-?\d+)$',
                  r'scoreboard players set @s \1 \2', line)
    line = re.sub(r'scoreboard players set (bombardaDropPlatform\w+) (\d+)$',
                  r'scoreboard players set \1 global \2', line)
    # Keep the 50M modulo baseline and growth at 1000 blocks/s under the new cap.
    line = line.replace('worldborder set 60000000 10000', 'worldborder set 59000000 9000')
    line = re.sub(r'\bfunction hp:([\w./-]+)', target, line)
    line = re.sub(r'modifier add ([\da-f-]+) max_health 100 add$', r'modifier add minecraft:\1 100 add_value', line)
    line = re.sub(r'"italic":\s*"(true|false)"', r'"italic":\1', line)
    if 'CustomName:' in line:
        line = custom_name(line)
    if 'tellraw ' in line and line.endswith(']]'):
        start = re.search(r'tellraw \S+ +(?=\[)', line)
        if start:
            _, size = json.JSONDecoder().raw_decode(line[start.end():])
            if line[start.end()+size:] == ']':
                line = line[:-1]
    line = OLD_PATH.sub(path, line)
    line = DUST.sub(r'particle minecraft:dust{color:[\1f,\2f,\3f],scale:\4f} ', line)
    line = BLOCK.sub(r'particle minecraft:\1{block_state:"\2"} ', line)
    line = ZERO.sub('] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:damage=0]', line)
    if 'Slot:103b,id:"minecraft:wooden_pickaxe",Unbreakable:1b,Damage:0,' in line:
        start = line.index(',nbt=!')
        _, end = read(line, start + len(',nbt=!'))
        assert line[end] == ']'
        line = line[:start] + '] unless items entity @s armor.head minecraft:wooden_pickaxe[minecraft:damage=0]' + line[end+1:]
    if 'clickEvent' in line or 'hoverEvent' in line:
        msg = re.search(r'(?:^| )(?:tellraw \S+|title \S+ (?:title|subtitle|actionbar)) +(?=[\[{])', line)
        if msg:
            return command(line[:msg.end()].rstrip()) + ' ' + text_json(line[msg.end():], command)
    match = ITEM.search(line)
    tail = ''
    if match and not line[max(0, match.start()-7):match.start()].endswith('effect '):
        item = mc(match[4])
        tail = ('item replace entity ' + command(match[2]) + ' with ' if match[2] else match[1] + ' ') + item
        end = match.end()
        if line[end:end+1] == '{':
            tag, end = read(line, end)
            parts = components(item, tag, command)
            tail += '[' + ','.join(k + '=' + dump(v) for k, v in parts.items()) + ']'
        tail += line[end:]
        line = line[:match.start()]
    if any(x in line for x in ('Count:', 'tag:', 'ActiveEffects:', 'Attributes:', 'Text1:', 'Inventory:',
                               'Command:', 'SpawnData:', '"SpawnData":', 'ArmorItems:', 'HandItems:', 'Item:', 'Particle:')):
        offset = 0
        out = ''
        while m := PAYLOAD.search(line, offset):
            obj, end = read(line, m.end())
            out += line[offset:m.end()] + dump(upgrade(obj, command, bool(m['predicate'])))
            offset = end
        line = out + line[offset:]
    return line + tail


UI = re.compile(r'(?:conversation/in_conversation|inventory/in_inventory|map/in_map|'
                r'pensive/in_pensive|potion_brewing/in_brewer|quests/in_questbook|settings/in_settings)_player[1-4]')
HORIZONTAL = ('if predicate {"condition":"minecraft:entity_properties","entity":"this",'
              '"predicate":{"distance":{"horizontal":{"min":0.001}}}} ')
UI_ATTRIBUTES = ('minecraft:generic.gravity', 'minecraft:generic.jump_strength')


def player_slot_command(name, line):
    """Keep the original conditions and bind only audited personal scores."""
    m = re.search(r'\bplayerID=([1-4])\b', line)
    if not m:
        return line
    slot = m[1]
    if name in ('conversation/conv/cedric', 'conversation/conv/percy'):
        npc = name.rsplit('/', 1)[1]
        if line.endswith(f'run scoreboard players set {npc} p1convOverride 10'):
            return line.replace('p1convOverride', f'p{slot}convOverride')
    village = re.fullmatch(r'conversation/conv/hogsmeade_(5[7-9]|6[0-8])', name)
    if village and slot == '1' and line.endswith(f'convState = hogsmeade{village[1]} p2convOverride'):
        return (line.replace('p2convOverride', 'p1convOverride') + '\n'
                + line.replace('playerID=1', 'playerID=2'))
    if name == 'quests/quests/sewer_rats/function' and 'Rats defeated!' in line:
        return re.sub(r'elikElixersRatsTimer p[23]Quests', f'elikElixersRatsTimer p{slot}Quests', line)
    if name == 'quests/timer/end_pensive_timer' and 'trackedQuestID=15' in line:
        return line.replace('if score lastStupefyPensiveTimer p1Quests <',
                            f'if score lastStupefyPensiveTimer p{slot}Quests <')
    return line


def ui_command(name, line):
    """Keep the original player/anchor context and the separate mouse wheel branch."""
    if 'playerID=' in line and ('convOverride' in line or 'Quests' in line):
        line = player_slot_command(name, line)
    summon = 'summon wither_skeleton ~ ~ ~ '
    if summon in line and 'hagridLayer2' in line and 'Passengers:' in line and not line.startswith('#'):
        # Spawn both layers independently so the client never tracks a mounted body.
        context, raw = line.split(summon, 1)
        base, end = read(raw)
        body, = base.pop('Passengers')
        entity_id = body.pop('id')
        assert end == len(raw) and entity_id == 'minecraft:armor_stand'
        return (context + summon + dump(base) + '\n' +
                context + 'summon armor_stand ~ ~1.8 ~ ' + dump(body))
    if name == 'misc/hagrid' and line.startswith('tp @e[tag=hagrid,tag=hagridLayer2,'):
        # The source passenger pose is 1.8 above layer 1 (2853.5,56,794.5).
        # Do not let the new mount offset override the body's explicit position.
        return ('execute on passengers if entity @s[tag=hagridLayer2] run ride @s dismount\n'
                + line.replace('] ~ ~ ~ ~ ~', '] ~ ~1.8 ~ ~ ~'))
    if name == 'inventory/clear_inventory_slots' and ' with minecraft:golden_axe[' in line:
        # A blank name still draws the purple tooltip frame on hover.
        return line.replace('minecraft:golden_axe[', 'minecraft:golden_axe[minecraft:hide_tooltip={},')
    if not UI.fullmatch(name) and name not in (
            'misc/read_hogwarts_letter/in_read_hogwarts_letter', 'draw_hotbar/draw_main_menu'):
        return line
    if line.startswith('execute ') and 'tag=select' in line and 'as @s[distance=0.001..' in line:
        # Test before 'at @s' changes the origin from the UI anchor to the player.
        return line.replace('as @s[distance=0.001..', HORIZONTAL + 'as @s[distance=0.001..', 1)
    m = re.fullmatch(r'(?:execute as (@s\[[^ ]+\]) run )?effect give (@s\S*) minecraft:levitation \d+ 255 true', line)
    if not m:
        return line
    # 255 used to behave as signed -1. Avoid upward acceleration and preserve
    # unrelated base values/modifiers. Refresh the lease only while rendering.
    prefix = 'execute as ' + (m[1] or m[2]) + ' '
    commands = [prefix + 'unless entity @s[tag=hpUiLocked] run attribute @s ' + attr
                + ' modifier add hp:ui_lock -1 add_multiplied_total' for attr in UI_ATTRIBUTES]
    return '\n'.join(commands + [prefix + 'run tag @s add hpUiLocked', prefix + 'run tag @s add hpUiHeld'])


def ui_cleanup():
    # Normal exits clear isLevitating. A missed exit or disconnect must not
    # leave a persistent player attribute when the menu stops refreshing.
    stale = '@a[tag=hpUiLocked,tag=!hpUiHeld]'
    return ['tag @a[tag=hpUiHeld,tag=!isLevitating] remove hpUiHeld',
            *[f'execute as {stale} run attribute @s {attr} modifier remove hp:ui_lock' for attr in UI_ATTRIBUTES],
            f'tag {stale} remove hpUiLocked', 'tag @a[tag=hpUiHeld] remove hpUiHeld']


def migrate():
    global location
    DYNAMIC.clear()
    CHANGES.clear()
    errors = []
    for file in sorted((BASE / 'function').rglob('*.mcfunction')):
        name = file.relative_to(BASE / 'function').with_suffix('').as_posix()
        lines = file.read_text(encoding='utf8').splitlines()
        for i, original in enumerate(lines):
            location = [name, i+1]
            try:
                result = ui_command(name, command(original.strip()))
                if result != original.strip():
                    lines[i] = result
                    CHANGES.setdefault(name, []).append(i+1)
            except Exception as exc:
                errors.append([location, repr(exc), original[:180]])
        if name == 'server_strangeness/loop':
            CHANGES.setdefault(name, []).append(len(lines)+1)
            lines.extend(ui_cleanup())
        if name in CHANGES:
            file.write_text('\n'.join(lines) + '\n', encoding='utf8', newline='\n')
    icons = 0
    for file in (BASE / 'advancement').rglob('*.json'):
        doc = json.loads(file.read_bytes())
        if 'display' not in doc:
            continue
        icon = doc['display']['icon']
        tag, _ = read(icon['nbt'])
        assert set(tag) <= {'HideFlags', 'Unbreakable', 'Damage', 'qDetect'}, icon
        if 'qDetect' in tag:
            tag['qDetect'] = True
        doc['display']['icon'] = dict(id=icon['item'], components=components(icon['item'], tag, command))
        file.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + '\n', encoding='utf8')
        icons += 1
    save('stage3-changes.json', CHANGES)
    save('stage3-dynamic.json', DYNAMIC)
    world = []
    with gzip.open(OUT / 'references.jsonl.gz', 'rt', encoding='utf8') as stream:
        for raw in stream:
            row = json.loads(raw)
            if row['context'] != 'Command' or not row['original']:
                continue
            location = [row['source'], row['location']]
            original = row['original']
            world.append(dict(source=location, original=original, command=command(original.strip().lstrip('/'))))
    save('stage3-world.json', world)
    save('stage3-errors.json', errors)
    for name in sorted(OPTIONAL):
        assert not (BASE / 'function' / (name + '.mcfunction')).exists()
        dest = BASE / 'tags/function/legacy_optional' / (name + '.json')
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(json.dumps({'values': [{'id': 'hp:' + name, 'required': False}]}), encoding='utf8')
    save('stage3-links.json', dict(aliases=ALIASES, optional=sorted(OPTIONAL)))
    print(len(CHANGES), sum(map(len, CHANGES.values())), icons, Counter(x['kind'] for x in DYNAMIC),
          len(errors), Counter(e[1] for e in errors).most_common(6))
    if errors:
        raise ValueError(errors[0])


if __name__ == '__main__':
    build()
    tags()
    migrate()

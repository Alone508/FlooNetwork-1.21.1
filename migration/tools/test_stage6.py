"""Offline checks only. A function reference is not proof of gameplay."""
import json
import re
from collections import Counter

from stage1 import OUT, PACK
from stage6 import ROOT, RUN, active
from stage3 import HORIZONTAL, UI, UI_ATTRIBUTES, custom_name, ui_command, ui_cleanup


def check_slots(commands):
    # Verify the generated selectors independently of the conversion rules.
    for npc in ('cedric','percy'):
        lines = commands['conversation/conv/'+npc].splitlines()
        writes = [l for l in lines if f'players set {npc} ' in l and l.endswith('convOverride 10')]
        assert len(writes) == 4, npc
        for i in range(1,5):
            assert any(f'playerID={i}' in l and f' p{i}convOverride 10' in l for l in writes)
    for j in range(57,69):
        key = f'conversation/conv/hogsmeade_{j}'
        reads = [l for l in commands[key].splitlines() if 'convState = ' in l]
        assert len(reads) == 4, key
        for i in range(1,5):
            assert any(f'delayConvTellraw=2,playerID={i}' in l and
                       l.endswith(f'hogsmeade{j} p{i}convOverride') for l in reads), (key,i)
    for i in range(1,5):
        assert any(f'playerID={i}' in l and f'elikElixersRatsTimer p{i}Quests matches ..100' in l
                   and f'player{i}quest' in l and 'Rats defeated!' in l
                   for l in commands['quests/quests/sewer_rats/function'].splitlines())
        assert any(f'playerID={i},trackedQuestID=15' in l and
                   f'lastStupefyPensiveTimer p{i}Quests < fastestStupefyPensiveTimer p{i}Quests' in l
                   and l.endswith(f'fastestStupefyPensiveTimer p{i}Quests = lastStupefyPensiveTimer p{i}Quests')
                   for l in commands['quests/timer/end_pensive_timer'].splitlines())


def check():
    baseline = OUT / 'stage5/converted/world/datapacks/hp'
    commands = {}
    changed = Counter()
    for path in ROOT.rglob('*.mcfunction'):
        key = path.relative_to(ROOT).with_suffix('').as_posix()
        lines = list(active(path))
        commands[key] = '\n'.join(line for _,line in lines)
        old = baseline / path.relative_to(PACK)
        if old.read_bytes() != path.read_bytes():
            changed[key.split('/')[0]] += 1
            expected = []
            for _, before in active(old):
                if 'CustomName:' in before:
                    before = custom_name(before)
                expected.extend(ui_command(key,before).splitlines())
            if key == 'server_strangeness/loop':
                expected.extend(ui_cleanup())
            assert expected == [line for _,line in lines], key
    print('changed functions',changed)
    check_slots(commands)
    bodies = [line for text in commands.values() for line in text.splitlines()
              if ' summon ' in line and 'hagridLayer2' in line]
    assert len(bodies) == 3
    assert all('summon armor_stand ~ ~1.8 ~ ' in line and 'Passengers:' not in line
               and 'NoGravity:1b' in line and 'Marker:1b' in line for line in bodies)
    registry = json.loads((OUT/'runtime/generated/reports/registries.json').read_bytes())
    assert set(UI_ATTRIBUTES) <= registry['minecraft:attribute']['entries'].keys()
    panels = [k for k in commands if UI.fullmatch(k)]
    assert len(panels) == 28
    for key in panels + ['misc/read_hogwarts_letter/in_read_hogwarts_letter','draw_hotbar/draw_main_menu']:
        text = commands[key]
        assert 'minecraft:levitation ' not in text and 'add hpUiHeld' in text, key
        for attr in UI_ATTRIBUTES:
            assert f'{attr} modifier add hp:ui_lock -1 add_multiplied_total' in text, key
            assert f'{attr} modifier remove hp:ui_lock' in commands['server_strangeness/loop']
    for key in panels:
        movement = [line for line in commands[key].splitlines() if 'distance=0.001..' in line and 'tag=select' in line]
        assert movement and all(HORIZONTAL+'as @s[' in line for line in movement), key
    assert sum(v.count(HORIZONTAL) for v in commands.values()) == 112
    assert not json.loads((OUT/'stage3-errors.json').read_bytes())
    edges = {k:set(re.findall(r'\bfunction hp:([a-z0-9_./-]+)',v)) for k,v in commands.items()}
    roots = {'main/main_global','server_strangeness/loop','setup/go_to_main_menu','draw_hotbar/draw_main_menu'}
    for i in range(1,5):
        wrapper = f'main/main_wrapper_player{i}'
        roots.add(wrapper)
        assert 'main/main' in edges[wrapper]
        assert f'playerID={i%4+1}' in commands[wrapper]
        assert f'0-0-5-0-{i%4+1} add questHolder' in commands[wrapper]
    reached = set()
    todo = list(roots)
    while todo:
        key = todo.pop()
        if key not in reached:
            reached.add(key)
            todo.extend(edges[key] - reached)
    modules = 'setup main input interaction conversation quests inventory items potion_brewing settings spells animation area_specific npc creatures health respawn reset_point discovery map travel_point barrier cutscenes pensive music ambience entity_culling'
    totals = {m:sum(k.startswith(m+'/') for k in reached) for m in modules.split()}
    print('reference graph',len(reached),totals)
    (RUN/'module-checks.json').write_text(json.dumps(totals,indent=2),encoding='utf8')
    assert all(totals.values())
    assert 'quests/quests/gringotts_vaults/mechanics' in edges['main/main_global']
    assert 'quests/setup_quests' in edges['quests/set_quest']
    assert 'quests/read_quests' in edges['quests/setup_quests']
    assert 'quests/draw_quest' in edges['quests/draw_quest_wrapper']
    for tag in ('hasPressedQ','hasPressedF','hasChangedSlot','isSneaking','hasRightClicked','hasDoubleRightClicked'):
        assert 'add '+tag in commands['input/input'] and 'remove '+tag in commands['input/input'], tag


if __name__ == '__main__':
    check()

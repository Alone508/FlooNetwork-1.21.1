"""Build the 1.21.1 resource pack without modifying the unpacked source."""
import hashlib
import io
import json
import re
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

from PIL import Image

from stage1 import ROOT, OUT, save

SOURCE = ROOT / 'resources'
PREFIX = 'assets/minecraft/'
ZIP = OUT / 'resources.zip'
SLICER = OUT / 'slicer.jar'
PARENTS = {
    'block/fence_gate_open': 'block/template_fence_gate_open',
    'block/fence_gate_closed': 'block/template_fence_gate',
    'block/wall_gate_open': 'block/template_fence_gate_wall_open',
    'block/wall_gate_closed': 'block/template_fence_gate_wall',
    'block/half_slab': 'block/slab',
}
TEXTURES = {
    'block/glazed_terracotta_yellow': 'block/yellow_glazed_terracotta',
    'block/stone_andesite': 'block/andesite', 'block/stonebrick': 'block/stone_bricks',
    'block/hardened_clay_stained_pink': 'block/pink_terracotta',
    'block/reeds': 'block/sugar_cane', 'block/planks_jungle': 'block/jungle_planks',
    'block/sandstone_fence_post': 'block/fence/sandstone_fence_post',
    'block/fence/sandstone_fence': 'block/fence/sandstone_fence_pole',
    'block/books_1': 'block/bookshelf', 'block/concrete_cyan_alt_4': 'block/cyan_concrete',
    'blocks/planks_oak': 'block/oak_planks', 'blocks/planks_acacia': 'block/acacia_planks',
    'blocks/trapdoor': 'block/oak_trapdoor', 'blocks/glass_pink': 'block/pink_stained_glass',
    'blocks/glass_pane_top_pink': 'block/pink_stained_glass_pane_top',
    'custom/streetSign': 'custom/signs/street_sign', 'custom/gramophone': 'custom/radio/gramophone',
    'gameplay_element/scroll': 'custom/scroll', 'gameplay_element/underground_library_map': 'custom/underground_library_map',
    'guis/fast_travel/info/locked': 'guis/fast_travel/lock',
    'item/marauders_map': 'guis/fast_travel/marauders_map',
    'guis/inventory/preview/frog_brain': 'guis/inventory/preview/toad_brain',
    'guis/inventory/preview/invisibility_cloak_quickslot': 'guis/inventory/preview/cloak_of_invisibility_quickslot',
    'painting/dutch_man': 'painting/dutch_man_frame',
    'blocks/e_particle': 'custom/signs/temporary/empty',
}
ENTITY = {'alex': 'player/slim/alex', 'steve': 'player/wide/steve',
          'snowman': 'snow_golem', 'squid': 'squid/squid'}
SLOTS = {'block/reeds': ('reeds', 'all'), 'creatures/normal_frog': ('1', '0'),
         'custom/globe_night': ('0', '6')}  # The missing faces are on the stand.
# Unreferenced drafts with no matching source texture. Tests check all incoming edges.
DRAFTS = {'creatures/pygmypuff_blue', 'custom/signs/sign_bracket_1', 'custom/vegetation/dead_fern',
          'gameplay_element/hogwarts_seal', 'guis/inventory/item_info/house_robe',
          'guis/inventory/item_info/house_scarf', 'guis/inventory/item_info/snapes_diary'}


def fit_car(model):
    # Keep the head transform intact while fitting the old -16.9688 extremity.
    factor = 24 / 24.9688
    for element in model['elements']:
        for key in ('from', 'to'):
            element[key] = [8 + (v - 8) * factor for v in element[key]]
        if 'rotation' in element:
            rotation = element['rotation']
            rotation['origin'] = [8 + (v - 8) * factor for v in rotation['origin']]
    head = model['display']['head']
    head['scale'] = [v / factor for v in head['scale']]


def encode(obj):
    return json.dumps(obj, ensure_ascii=False, separators=(',', ':')).encode()


def sliced():
    assert hashlib.sha256(SLICER.read_bytes()).hexdigest() == 'ce74dbd265cfb422f75c8ce4427647ef8d32f46de543ad04525671d5b7fec5ac'
    with tempfile.TemporaryDirectory(dir=OUT) as tmp:
        base = Path(tmp)
        gui = 'assets/minecraft/textures/gui'
        for file in (SOURCE / gui).rglob('*.png'):
            dest = base / 'in' / file.relative_to(SOURCE)
            dest.parent.mkdir(parents=True, exist_ok=True)
            if file.name == 'recipe_book.png':
                with Image.open(file) as im:
                    assert im.getbbox() is None
                    im.convert('RGBA').resize((256, 256)).save(dest)
            else:
                dest.write_bytes(file.read_bytes())
        with (OUT / 'slicer.log').open('wb') as log:
            subprocess.run(['java', '-jar', str(SLICER), str(base / 'in'), str(base / 'out')],
                           stdout=log, stderr=subprocess.STDOUT, check=True)
        return {f.relative_to(base / 'out').as_posix(): f.read_bytes()
                for f in (base / 'out' / gui / 'sprites').rglob('*') if f.is_file()}


def vines():
    # Source geometry faces S, NE, EW and NEW respectively. No four-sided
    # model was provided, so compose the fourth wall separately.
    faces = 'nesw'
    keys = ('north','east','south','west')
    parts = []
    for up in (False, True):
        for mask in range(16):
            sides = {faces[i] for i in range(4) if mask & (1 << i)}
            when = dict(zip(keys, ('true' if f in sides else 'false' for f in faces)))
            when['up'] = str(up).lower()
            def add(model, angle=0):
                parts.append(dict(when=when, apply=dict(model='block/vine_'+model, y=angle)))
            if not sides:
                add('u')
                continue
            opposite = sides in ({'e','w'}, {'n','s'})
            count = min(len(sides),3)
            source = 'ew' if opposite else ('','s','ne','new')[count]
            angle = next(i*90 for i in range(4) if
                         {faces[(faces.index(f)+i)%4] for f in source} <= sides)
            add(str(count) + ('u' if up else '') + ('_opposite' if opposite else ''),angle)
            if len(sides)==4:
                add('1')
    return {'multipart':parts}


def build(client):
    with zipfile.ZipFile(client) as jar:
        assert json.loads(jar.read('version.json'))['id'] == '1.21.1'
        native = set(jar.namelist())
    output = sliced()
    output[PREFIX+'blockstates/vine.json'] = encode(vines())
    # The legacy icons sheet has stray alpha in the attack meter cells.
    for key in list(output):
        if '/gui/sprites/hud/' in key and '_attack_indicator_' in key and key.endswith('.png'):
            with Image.open(io.BytesIO(output[key])) as original:
                buf = io.BytesIO()
                Image.new('RGBA', original.size).save(buf, format='PNG')
                output[key] = buf.getvalue()
    changes = {}
    files = sorted(f for f in SOURCE.rglob('*') if f.is_file())
    textures = {f.relative_to(SOURCE).as_posix() for f in files if f.suffix == '.png'} | native
    by_name = {}
    for key in textures:
        if key.startswith(PREFIX + 'textures/') and key.endswith('.png'):
            by_name.setdefault(key.split('/')[-1][:-4], []).append(key[len(PREFIX+'textures/'):-4])

    def texture(ref):
        old = ref.removeprefix('minecraft:')
        if old.startswith('#') or PREFIX + 'textures/' + old + '.png' in textures:
            return ref
        key = old.replace("'", '').replace('tranfiguration', 'transfiguration').replace('_wizard_hat', '_hat')
        candidates = by_name.get(key.split('/')[-1], [])
        new = TEXTURES.get(old, candidates[0] if len(candidates) == 1 else key)
        if new != old:
            assert PREFIX + 'textures/' + new + '.png' in textures, new
            changes[old] = new
        return new

    meta = json.loads((SOURCE / 'pack.mcmeta').read_bytes())
    meta['pack']['pack_format'] = 34
    output['pack.mcmeta'] = encode(meta)
    omitted = []
    for file in files:
        key = file.relative_to(SOURCE).as_posix()
        if key == 'pack.mcmeta':
            continue
        if key.endswith('.txt'):
            output['credits/' + file.name] = file.read_bytes()
            continue
        if file.suffix not in ('.png', '.json', '.mcmeta', '.ogg', '.ttf', '.properties') or key.endswith(
                ('textures/block/lily_pad.json', 'font/default_old.json',
                 'sounds/custom/gameplay_element/potion_cauldron/cauldron_bubbling.ogg')):
            # The unused bubbling sample is RIFF/WAVE despite its extension.
            omitted.append(key)
            continue
        key = key.lower().replace("'", '')
        if key.removeprefix(PREFIX + 'models/').removesuffix('.json') in DRAFTS:
            omitted.append(key)
            continue
        if key == PREFIX + 'blockstates/grass.json':
            key = PREFIX + 'blockstates/short_grass.json'
        elif key == PREFIX + 'blockstates/grass_path.json':
            key = PREFIX + 'blockstates/dirt_path.json'
        if key == PREFIX + 'blockstates/iron_door.json':
            # Vanilla's new left/right models already use the pack's iron door textures.
            omitted.append(key)
            continue
        if key.startswith(PREFIX + 'textures/entity/') and Path(key).stem in ENTITY:
            old = Path(key).stem
            if key == PREFIX + 'textures/entity/' + old + '.png':
                key = PREFIX + 'textures/entity/' + ENTITY[old] + '.png'
        if not re.fullmatch(r'[a-z0-9_./-]+', key):
            omitted.append(key)
            continue
        raw = file.read_bytes()
        if key.endswith(('.json', '.mcmeta')):
            if key.endswith('/lang/jbo.json'):
                raw = b'{' + raw.split(b'"lang{', 1)[1]
            data = json.loads(raw)
            if key == PREFIX + 'font/default.json':
                # Legacy unicode_page_02: U+02C8 is transparent; U+02D9 draws the dotted divider.
                widths = (SOURCE / PREFIX / 'font/glyph_sizes.bin').read_bytes()
                assert widths[0x2c8] == 0x44 and widths[0x2d9] == 0x34
                with Image.open(SOURCE / PREFIX / 'textures/font/unicode_page_02.png') as page:
                    dot = page.convert('RGBA').crop((147, 208, 149, 224))
                    buf = io.BytesIO()
                    dot.save(buf, format='PNG')
                output[PREFIX + 'textures/font/floo_divider.png'] = buf.getvalue()
                data['providers'][:0] = [
                    dict(type='space', advances={'\u02c8': 1.5}),
                    dict(type='bitmap', file='minecraft:font/floo_divider.png',
                         height=8, ascent=7, chars=['\u02d9'])]
            if key == PREFIX + 'blockstates/cauldron.json':
                output[PREFIX + 'blockstates/water_cauldron.json'] = encode({'variants': {
                    'level=1': data['variants']['level=1'],
                    'level=2': {'model': 'block/water_cauldron_level2'},
                    'level=3': {'model': 'block/water_cauldron_full'}}})
                data = {'variants': {'': data['variants']['level=0']}}
            if '/models/' in key:
                model = key.removeprefix(PREFIX + 'models/')[:-5]
                if model in {'guis/hide_real_inventory' + suffix for suffix in ('', '_left', '_right')}:
                    # Oversized overlapping masks must sample inside the solid black tile.
                    for face in data['elements'][0]['faces'].values():
                        face['uv'] = [7, 7, 9, 9]
                if model in SLOTS:
                    slot, source = SLOTS[model]
                    assert slot not in data['textures']
                    data['textures'][slot] = data['textures'][source]
                if key.endswith('/custom/ford_anglia/ford_anglia.json'):
                    fit_car(data)
                if data.get('parent') in PARENTS:
                    data['parent'] = PARENTS[data['parent']]
                for slot, ref in list(data.get('textures', {}).items()):
                    if ref in ('blocks/e_texture', 'block/e_texture', 'guis/quest_icon/quest_icon_exclamation0',
                               'guis/inventory/quick_slot_hotbar') and ('"#' + slot + '"') not in json.dumps(data):
                        del data['textures'][slot]
                        continue
                    data['textures'][slot] = texture(ref)
                for entry in data.get('overrides', []):
                    entry['model'] = entry['model'].replace("'", '')
            if key.endswith('/sounds.json'):
                # Match the loops for ambiencePlaying 15 and 18 in play_ambient_sound.
                data['custom.ambient.cave.hall_fade'] = data['custom.ambient.hogwarts.hall_fade']
                data['custom.ambient.diagon_alley.knockturn_alley_store_fade'] = data[
                    'custom.ambient.diagon_alley.knockturn_alley_shop_fade']
                for event in data.values():
                    for sample in event['sounds']:
                        if isinstance(sample, dict) and isinstance(sample.get('stream'), str):
                            assert sample['stream'] in ('true', 'false')
                            sample['stream'] = sample['stream'] == 'true'
            raw = encode(data)
        if key in output:
            assert output[key] == raw, key
        output[key] = raw
    directories = ['custom', 'guis', 'npc', 'creatures', 'gameplay_element', 'painting', 'rr', 'spells', 'models']
    sources = [dict(type='directory', source=k, prefix=k + '/') for k in directories]
    entity = {ref for k,raw in output.items() if '/models/' in k and k.endswith('.json')
              for ref in json.loads(raw).get('textures', {}).values() if ref.startswith('entity/')}
    sources.extend(dict(type='single', resource=key) for key in sorted(entity))
    output[PREFIX + 'atlases/blocks.json'] = encode(dict(sources=sources))
    save('stage4-build.json', dict(textures=changes, omitted=omitted))
    with zipfile.ZipFile(ZIP, 'w') as archive:
        for name, raw in sorted(output.items()):
            info = zipfile.ZipInfo(name)
            archive.writestr(info, raw, compress_type=zipfile.ZIP_DEFLATED, compresslevel=6)
    print(len(output), ZIP.stat().st_size, hashlib.sha1(ZIP.read_bytes()).hexdigest())


if __name__ == '__main__':
    build(Path(sys.argv[1]))

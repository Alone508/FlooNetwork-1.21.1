"""Produce a reviewable diff without normalizing the original evidence."""
import json
from collections import Counter

from world5 import BASE, OUT, TARGET, n


def inventory(tag):
    items = Counter()
    def walk(v):
        if isinstance(v, n.Compound):
            if 'id' in v and ('Count' in v or 'count' in v):
                count = int(v.get('Count', v.get('count', 0)))
                if count and v['id'] != 'minecraft:air':
                    ident = str(v['id'])
                    items['minecraft:red_dye' if ident == 'minecraft:rose_red' else ident] += count
            for field in v.values():
                walk(field)
        elif isinstance(v, n.List):
            for child in v:
                walk(child)
    walk(tag)
    return items


def scores(world):
    data = n.load(world / 'data/scoreboard.dat')['data']
    return {k: {str(t['Name']): t.get('CriteriaName', '') for t in data[k]} for k in ('Teams','Objectives')} | {
        'scores': {str(t['Objective'])+'/'+str(t['Name']): int(t['Score']) for t in data['PlayerScores']}}


def compare():
    old = json.loads((BASE/'source.json').read_bytes())
    new = json.loads((BASE/'converted.json').read_bytes())
    a, b = BASE/'snapshot', TARGET
    diff = {}
    def delta(key, left, right):
        diff[key] = dict(before=len(left), after=len(right), lost=sorted(left.keys()-right.keys()),
                         added=sorted(right.keys()-left.keys()),
                         changed=sorted(k for k in left.keys() & right.keys() if left[k] != right[k]))
    before, after = scores(a), scores(b)
    for k in before:
        delta(k, before[k], after[k])
    for k in ('commands','entities','signs','containers','structures'):
        delta(k, old[k], new[k])
    def maps(world):
        return {f.name: f.read_bytes() for f in (world/'data').glob('map_*.dat')}
    delta('maps', maps(a), maps(b))
    for key, v in diff.items():
        print(key,v['before'],v['after'],len(v['lost']),len(v['added']),len(v['changed']),v['lost'][:2])
        assert not v['lost'] and not v['added'], key
        if key in ('Teams','Objectives','scores','maps','structures'):
            assert not v['changed'], key
    expected = { './'+','.join(map(str,row['source'][1][0])): row['command'].lstrip('/')
                 for row in json.loads((OUT / 'stage3-world.json').read_bytes()) }
    for k, (state, cmd, *flags) in new['commands'].items():
        assert [state,*flags] == [old['commands'][k][0],*old['commands'][k][2:]], k
        assert cmd.lstrip('/') == expected.get(k,''), k
    def normalize(text):
        return json.loads(text,object_hook=lambda d: d['text'] if set(d)=={'text'} else d)
    for k, v in old['signs'].items():
        x = n.parse_nbt(v)
        y = n.parse_nbt(new['signs'][k])['front_text']['messages']
        for i, msg in enumerate(y,1):
            if normalize(x['Text'+str(i)]) != normalize(msg):
                diff.setdefault('sign_text',[]).append(k)
    for kind in ('entities','containers'):
        for k in old[kind].keys() & new[kind].keys():
            x,y = (n.parse_nbt(d[kind][k][1] if kind=='entities' else d[kind][k]) for d in (old,new))
            left, right = inventory(x), inventory(y)
            if left != right:
                diff.setdefault('items',{})[k] = [left,right]
            if kind == 'entities':
                if set(x.get('Tags',[])) != set(y.get('Tags',[])):
                    diff.setdefault('tags',[]).append(k)
                if x.get('Pos') != y.get('Pos'):
                    diff.setdefault('moved',[]).append(k)
                for olditem,newitem in zip(x.get('ArmorItems',[]),y.get('ArmorItems',[])):
                    tag = olditem.get('tag',{})
                    custom = newitem.get('components',{}).get('minecraft:custom_data',{})
                    for field,val in tag.items():
                        if field.startswith(('quests.', 'invItem.')) and custom.get(field)!=val:
                            diff.setdefault('custom',[]).append([k,field])
    print({k:len(v) for k,v in diff.items() if k in ('items','tags','moved','custom')})
    (BASE/'comparison.json').write_text(json.dumps(diff,indent=2),encoding='utf8')
    assert not any(k in diff for k in ('items','moved','tags','custom','sign_text')), diff.keys()


if __name__ == '__main__':
    compare()

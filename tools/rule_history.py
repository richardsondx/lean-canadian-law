"""Join each block and rule to exact bilingual section observations, without interpolation."""
import argparse
from collections import Counter
from datetime import date
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def load(path):
    return json.loads((ROOT / path).read_text())


def records():
    registry = {r['id']: r['act'].rsplit('(', 1)[1][:-1]
                for r in load('docs/rules-blocks.json')['blocks'] if r['status'] == 'done'}
    for block, act in registry.items():
        if block.startswith('pilot-'):
            rows = load('results/f6-rules.json')[act]
        else:
            name = 'stage1-cwb' if block == 'ita-cwb' else block
            rows = load(f'results/{name}-rules.json')
        for row in rows:
            label = str(row['section'])
            code = act
            if block.startswith('pcmltfr-') and label != '2':
                code = 'SOR/2002-184'
            if code == 'I-3.3' and label in ('1100', '1101', '1102'):
                code = 'C.R.C., c. 945'
            if code == 'E-15' and label.startswith('Sch. IX, Part '):
                label = 'Sch. IX'
            yield block, row['id'], code, label


def compare(pair, label, on):
    old, pin = pair
    if on not in (old['date'], pin['date']):
        return 'unobserved'
    if 'repealed:' + label in pin['sections']:
        observed = pin if on == pin['date'] else old
        return 'repealed' if 'repealed:' + label in observed['sections'] else 'review_repeal'
    if label not in pin['sections']:
        return 'missing_at_pin'
    if on == pin['date']:
        return 'pinned'
    if label not in old['sections']:
        return 'missing_at_earlier_observation'
    if old['sections'][label] != pin['sections'][label]:
        return 'changed'
    return 'matching_section'


def report(block=None, rule=None, on=None):
    evidence = load('results/lift-history.json')
    if evidence['baseline'] != (ROOT / 'docs/source-commit.txt').read_text().strip():
        raise ValueError('stale baseline')
    groups = {}
    for b, key, code, label in records():
        if block and b != block or rule and key != rule:
            continue
        pair = evidence['laws'][code]
        if [entry['commit'] for entry in pair] != [evidence['historical'], evidence['baseline']]:
            raise ValueError(f'{code}: unexpected observation order')
        day = on or pair[0]['date']
        status = compare(pair, label, day)
        if rule:
            return dict(block=b, rule=key, instrument=code, section=label, date=day,
                        comparison=status, historicalApplicability='not established',
                        observations=[dict(commit=x['commit'], date=x['date'],
                                           digests=x['sections'].get(label) or x['sections'].get('repealed:' + label)) for x in pair])
        groups.setdefault(b, Counter())[status] += 1
    if not groups:
        raise ValueError('unknown block or rule')
    return dict(date=on or 'earlier observation', blocks=groups, totals=sum(groups.values(), Counter()))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--block')
    parser.add_argument('--rule')
    parser.add_argument('--date', type=date.fromisoformat)
    args = parser.parse_args()
    if args.rule and not args.block:
        parser.error('--rule requires --block because shared IDs can recur')
    print(json.dumps(report(args.block, args.rule, args.date and args.date.isoformat()), indent=2))

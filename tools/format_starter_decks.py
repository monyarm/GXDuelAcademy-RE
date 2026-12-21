#!/usr/bin/env python3
"""Generate starter_decks.S (the card lists, file 0x17F3D44..0x17F451C) and
starter_deck_table.S (0x17F451C, the four deck slots) from
src/data/decks/starter/*.ydk; layout in export_starter_decks.py.  Each
`# <card name>` comment starts a new {card, copies} pair."""

import glob
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cards, cdata, paths  # noqa: E402

from export_starter_decks import DIR  # noqa: E402


def read(path: str) -> tuple[dict, list]:
    """(header fields, [[ordinal, copies]])."""
    pc = {c['passcode']: int(c['ordinal']) for c in cards.load()}
    head, pairs = {}, []
    for line in open(path, encoding='utf-8'):
        line = line.strip()
        if line.startswith('# gxda-starter'):
            head = dict(f.split('=') for f in line.split()[2:] if '=' in f)
        elif line.startswith('#'):
            if line != '#main':
                pairs.append(None)
        elif line:
            tok, *ann = line.split()
            o = int(tok[4:]) if tok.startswith('ORD:') else pc[tok]
            if pairs[-1] is None:
                pairs[-1] = [o, 0 if ann == ['#alt=0'] else 1]
            else:
                assert pairs[-1][0] == o and ann != ['#alt=0'], f'{path}: {line} (card differs from its comment group)'
                pairs[-1][1] += 1
    return head, pairs


def main() -> int:
    decks = {os.path.basename(p)[:-4]: read(p) for p in glob.glob(os.path.join(DIR, '*.ydk'))}
    slots = sorted((int(h['slot']), name) for name, (h, _) in decks.items() if 'slot' in h)
    order = []
    for slot, name in slots:
        order.append(name)
        order += [n for n, (h, _) in decks.items() if h.get('after') == str(slot)]
    w, t = cdata.CData(), cdata.CData().label('starter_deck_table')
    for name in order:
        h, pairs = decks[name]
        w.label(f'starter_deck_{name}')
        for o, n in pairs:
            w.words32([o, n])
        if 'slot' in h:
            t.words32([int(h['slot'])])
            label = f'starter_deck_{name}'
            t.expr_words([f'(u32){label}'], [label])
            t.words32([len(pairs)])
            label = h['name']
            t.expr_words([f'(u32){label}'], [label])
    asmout.write_file(paths.generated('c_src/starter_decks.c'),
                      w.render('format_starter_decks.py'))
    asmout.write_file(paths.generated('c_src/starter_deck_table.c'),
                      t.render('format_starter_decks.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Extract the deck-edit tutorial into src/data/tutorial.json (committed source data,
ROM-derived): {"hand_positions", "scripts", "cards"}.

ROM (file offsets):
  0x17EFDBC  hand_positions: 16 x {u32 mode, u16 x, u16 y}, the pointing
             hand (_F_080BAFF8)
  0x17EFE3C  scripts: 8 command lists (pointer table 0x17F08A4, run by
             _F_080BB228), 8-byte commands {u8 op, u8 0, u16 a, u16 b, u16 c}
             written [op, a, b, c] (trailing zeros dropped); ops: text (show
             help text id c, src/data/help_texts.json, a = style), prompt
             (F_080B2508(38, a, c)), action (F_080B2508(a, b); a picks the
             action), wait (c frames), wait_input, sound (F_080E6D88(a))
  0x17F08C4  cards: 94 x {u8 group, u8 0, u16 card ordinal, u8 flags, 3 x 0}
             (_F_080B140: the cards the tutorial shows / adds, filtered by
             group), written {"card", "group", "flags"} (zeros left out)
Ends 0x17F0BB4.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402
from gxda.events import enums  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'tutorial.json')
HAND, SCRIPTS, SCRIPT_PTRS, CARDS, END = 0x17EFDBC, 0x17EFE3C, 0x17F08A4, 0x17F08C4, 0x17F0BB4
OPS = ['text', 'prompt', 'action', 'wait', 'wait_input', 'sound']


def extract() -> dict:
    card = enums()['card_ordinal'][0]
    hand = [list(r) for r in struct.iter_unpack('<IHH', rom.read(HAND, SCRIPTS - HAND))]
    ptrs = [paths.off(p) for p in struct.unpack('<8I', rom.read(SCRIPT_PTRS, 32))]
    assert ptrs[0] == SCRIPTS and ptrs == sorted(ptrs)
    scripts = []
    for start, end in zip(ptrs, ptrs[1:] + [SCRIPT_PTRS]):
        cmds = []
        for op, z, a, b, c in struct.iter_unpack('<BBHHH', rom.read(start, end - start)):
            assert z == 0 and op < len(OPS)
            args = [a, b, c]
            while args and not args[-1]:
                args.pop()
            cmds.append([OPS[op]] + args)
        scripts.append(cmds)
    cards = []
    for g, z, c, flags, pad in struct.iter_unpack('<BBHB3s', rom.read(CARDS, END - CARDS)):
        assert z == 0 and pad == bytes(3)
        r = {'card': card.get(c, c)}
        if g:
            r['group'] = g
        if flags:
            r['flags'] = flags
        cards.append(r)
    return {'hand_positions': hand, 'scripts': scripts, 'cards': cards}


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    d = extract()
    lines = ['{', ' "hand_positions": ' + json.dumps(d['hand_positions']) + ',', ' "scripts": [']
    lines += ['  [\n' + ',\n'.join('   ' + json.dumps(c) for c in s) + '\n  ]' + (',' if k < len(d['scripts']) - 1 else '')
              for k, s in enumerate(d['scripts'])]
    lines += [' ],', ' "cards": [']
    lines += [',\n'.join('  ' + json.dumps(c) for c in d['cards']), ' ]', '}']
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

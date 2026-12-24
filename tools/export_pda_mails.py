#!/usr/bin/env python3
"""Extract the PDA mail / gossip messages into src/data/pda_mails.json
(committed source data, ROM-derived): a list of {"character", "expression", "room", "text"},
and `arrives` (format_pda_mails.py), which is code in the ROM: --force keeps it.

ROM: file 0x17F2F94 (read by _F_080C1B98 / _F_080C23A0), 12-byte records
{u16 character id (sender; a name from characters.json when it has one),
u16 expression of the portrait, u32 room, text pointer}; "text" is the
text pool id (src/data/text_pool.json / the event scripts own the string),
null for a record without text.  The duel accept/decline tables follow at
0x17F31EC.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, textpool  # noqa: E402
from gxda.events import enums  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'pda_mails.json')
TABLE, END = 0x17F2F94, 0x17F31EC


def extract() -> list:
    chars, expressions, rooms = (enums()[k][0] for k in ('character', 'expression', 'room'))
    ids = {o: i for i, o in textpool.real_ids().items()}
    out = []
    for ch, expression, room, ptr in struct.iter_unpack('<HHII', rom.read(TABLE, END - TABLE)):
        out.append({'character': chars[ch], 'expression': expressions[expression], 'room': rooms[room],
                    'text': ids[paths.off(ptr) - textpool.BASE] if ptr else None})
    return out


def dump(mails: list) -> str:
    """A line per mail, its `arrives` on the next."""
    line = lambda m: json.dumps(m, ensure_ascii=False).replace(', "arrives"', ',\n  "arrives"')
    return '[\n' + ',\n'.join(' ' + line(m) for m in mails) + '\n]\n'


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    mails = extract()
    if os.path.exists(OUT):
        with open(OUT, encoding='utf-8') as f:
            for mail, old in zip(mails, json.load(f)):
                mail |= {k: v for k, v in old.items() if k == 'arrives'}
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write(dump(mails))
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

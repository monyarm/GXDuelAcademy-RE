#!/usr/bin/env python3
"""Extract the PDA mail / gossip messages into src/data/pda_mails.json
(committed source data, ROM-derived): a list of {"character", "kind", "value", "text"}.

ROM: file 0x17F2F94 (read by _F_080C1B98 / _F_080C23A0), 12-byte records
{u16 character id (sender; a name from characters.json when it has one),
u16 kind, u32 value (meanings not confirmed), text pointer}; "text" is the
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
    chars = enums()['character'][0]
    first = {}
    for i, o in enumerate(textpool.offsets()):
        first.setdefault(o, i)
    out = []
    for ch, kind, value, ptr in struct.iter_unpack('<HHII', rom.read(TABLE, END - TABLE)):
        out.append({'character': chars.get(ch, ch), 'kind': kind, 'value': value,
                    'text': first[paths.off(ptr) - textpool.BASE] if ptr else None})
    return out


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(' ' + json.dumps(r, ensure_ascii=False) for r in extract()) + '\n]\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

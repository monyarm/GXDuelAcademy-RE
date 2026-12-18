#!/usr/bin/env python3
"""Print a C struct skeleton for a named RAM block, from tools/ram_inventory.py's
report (run that first): one member per accessed offset (u8/u16/u32 by the
widest access, unk_<OFF>), bitfields where the code shifts/masks a unit
(unk_<OFF>_<BIT>), u8 filler arrays between them.  The block size is
<NAME>_SIZE from const.inc (SCREAMING_CASE of the name), else it ends after the
last accessed byte.  The output is a starting point for src/include/structs/: once
committed, the header is the source and is edited by hand.

  python3 tools/struct_skeleton.py CardListParams [> src/include/structs/CardListParams.h]"""

import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402
from ram_inventory import consts  # noqa: E402

TYPES = {1: 'u8', 2: 'u16', 4: 'u32'}


def size_name(name: str) -> str:
    return re.sub(r'(?<!^)(?=[A-Z])', '_', name).upper() + '_SIZE'


def skeleton(name: str, inv: dict, cv: dict) -> str:
    base = cv[name]
    size = cv.get(size_name(name))
    acc = {}
    for k, v in inv['accesses'].items():
        if k.startswith('?'):
            continue
        a = int(k, 16)
        if a >= base and (size is None or a < base + size):
            w = max({'b': 1, 'h': 2, 'w': 4}[x] for x in v['widths'])
            acc[a - base] = w
    if size is None:
        # without a size the block ends at the next named block (or the last access)
        nxt = min([v for n, v in cv.items() if base < v < base + 0x10000 and not n.endswith('_SIZE')
                   and n[0].isupper() and not n.startswith('UnkRam_')], default=None)
        end = min(nxt or base + 0x10000, base + 0x10000, (base | 0xFFFF) + 1 if base < 0x03000000 else 0x03008000)
        acc = {o: w for o, w in acc.items() if base + o < end}
        size = (max((o + w for o, w in acc.items()), default=0) + 3) & ~3   # the compiler pads to 4
    bits = {int(k, 16) - base: v for k, v in inv['bitfields'].items()
            if base <= int(k, 16) < base + size}
    out = [f'struct {name}', '{']
    pos = 0
    for off in sorted(set(acc) | set(bits)):
        w = acc.get(off, 1)
        fields = [f for f in bits.get(off, []) if f['unit'] == max((x['unit'] for x in bits.get(off, [])), default=0)]
        if fields:
            w = max(w, fields[0]['unit'])
        if off < pos or off % w:
            continue                      # overlaps the previous member / misaligned access
        if off > pos:
            out.append(f'    u8 unk_{pos:X}[0x{off - pos:X}];')
        t = TYPES[w]
        # non-overlapping bitfields of the chosen unit, LSB first, gaps filled
        bf, bit = [], 0
        for f in sorted(fields, key=lambda f: (f['bit'], -f['width'])):
            if f['bit'] < bit or f['bit'] + f['width'] > w * 8:
                continue
            if f['bit'] > bit:
                bf.append(f'    {t} unk_{off:X}_{bit}:{f["bit"] - bit};')
            ts = TYPES[w].replace('u', 's') if f['signed'] else t
            bf.append(f'    {ts} unk_{off:X}_{f["bit"]}:{f["width"]};')
            bit = f['bit'] + f['width']
        if bf:
            if bit < w * 8:
                bf.append(f'    {t} unk_{off:X}_{bit}:{w * 8 - bit};')
            out += bf
        else:
            out.append(f'    {t} unk_{off:X};')
        pos = off + w
    if size > pos:
        out.append(f'    u8 unk_{pos:X}[0x{size - pos:X}];')
    out.append(f'}}; /* size 0x{size:X} */')
    out.append('')
    out.append(f'extern struct {name} {name};')
    return '\n'.join(out) + '\n'


def main() -> int:
    inv = json.load(open(os.path.join(paths.ROOT, 'tmp', 'ram_inventory.json')))
    cv = consts()
    for name in sys.argv[1:]:
        print(skeleton(name, inv, cv))
    return 0


if __name__ == '__main__':
    sys.exit(main())

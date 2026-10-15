#!/usr/bin/env python3
"""List the copy calls that load ROM data (VRAM / palette / RAM copies) and
map them onto the raw .incbin regions coverage.py reports: for every raw
region, the source offsets code copies from, with destination kind, size
and caller.  Register values are tracked through straight-line ldr/movs/
lsl/add sequences in the function sources, so sizes are exact where the
call site uses constants.

  python3 tools/find_loads.py [--min BYTES]
"""

import argparse
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

# copy routines: name -> (src arg, size arg or None); F_080E3D74 = OBJ tiles (dst, src, w, h)
CALLS = {'LoadDataInWordChuncks': 'size', 'F_080E1CBC': 'size', 'F_080E1C9C': 'size',
         'F_080E3D74': 'wxh', 'F_080DC76C': 'map', 'F_080841EC': 'scene', 'F_08083480': None,
         'F_08083558': None}


def symbols() -> dict:
    obj = os.path.join(paths.ROOT, 'tmp', 'sym.o')
    out = subprocess.run(['arm-none-eabi-nm', obj], capture_output=True, text=True, check=True).stdout
    return {f[2]: int(f[0], 16) + paths.ROM_BASE for f in (l.split() for l in out.splitlines()) if len(f) == 3}


def scan(sy: dict) -> list:
    def val(tok):
        if re.fullmatch(r'0x[0-9A-Fa-f]+|\d+', tok):
            return int(tok, 0)
        return sy.get(tok)
    out = []
    for name in sorted(os.listdir(os.path.join(paths.ASM_DIR, 'func'))):
        regs = {}
        for line in open(os.path.join(paths.ASM_DIR, 'func', name), errors='ignore'):
            ln = line.split('@')[0].strip()
            if ln.endswith(':'):
                regs = {}
            elif m := re.match(r'ldr\s+(r\d), =(\S+)$', ln):
                regs[m[1]] = val(m[2])
            elif m := re.match(r'movs?\s+(r\d), #(-?\d+)$', ln):
                regs[m[1]] = int(m[2])
            elif m := re.match(r'lsls?\s+(r\d), (r\d), #(\d+)$', ln):
                v = regs.get(m[2])
                regs[m[1]] = v << int(m[3]) & 0xFFFFFFFF if v is not None else None
            elif m := re.match(r'adds?\s+(r\d), (r\d), #(\d+)$', ln):
                v = regs.get(m[2])
                regs[m[1]] = v + int(m[3]) if v is not None else None
            elif m := re.match(r'bl\s+(\S+)', ln):
                if m[1] in CALLS:
                    out.append((name[:-2], m[1], [regs.get(f'r{i}') for i in range(4)]))
                regs = {}
            elif m := re.match(r'\w+\s+(r\d),', ln):
                if not ln.startswith(('cmp', 'str', 'tst')):
                    regs[m[1]] = None
    return out


def kind(d) -> str:
    if d is None:
        return '?'
    for lo, hi, k in ((0x05000000, 0x05000200, 'BGpal'), (0x05000200, 0x05000400, 'OBJpal'),
                      (0x06010000, 0x06018000, 'OBJtiles'), (0x06000000, 0x06010000, 'BGvram')):
        if lo <= d < hi:
            return f'{k}+{d - lo:#x}'
    return f'RAM {d:#x}' if 0x02000000 <= d < 0x04000000 else hex(d)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    ap.add_argument('--min', type=int, default=0, help='only regions of at least this many bytes')
    args = ap.parse_args()
    tmp = os.path.join(paths.ROOT, 'tmp', 'coverage.json')
    subprocess.run([sys.executable, os.path.join(paths.ROOT, 'tools', 'coverage.py'), '--all', '--json', tmp],
                   check=True, stdout=subprocess.DEVNULL)
    regions = sorted((s, e) for _, s, e in json.load(open(tmp))['regions'])
    rows = {}
    for fn, call, (r0, r1, r2, r3) in scan(symbols()):
        for src in (r1, r3):
            if isinstance(src, int) and paths.ROM_BASE <= src < paths.ROM_BASE + 0x2000000:
                off = src - paths.ROM_BASE
                reg = next(((s, e) for s, e in regions if s <= off < e), None)
                if reg:
                    size = f'{r2}x{r3} tiles' if CALLS[call] == 'wxh' else r2
                    rows.setdefault(reg, set()).add((off, call, kind(r0 if src is r1 else None), str(size), fn))
    for (s, e), rs in sorted(rows.items(), key=lambda kv: kv[0][0] - kv[0][1]):
        if e - s < args.min:
            continue
        print(f'== {s:07X}-{e:07X} ({e - s} bytes)')
        for off, call, k, size, fn in sorted(rs):
            print(f'   {off:07X} {call:22s} {k:18s} size={size:12s} <- {fn}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

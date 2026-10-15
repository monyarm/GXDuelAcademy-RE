#!/usr/bin/env python3
"""RAM inventory: which RAM addresses the code uses, and how.

Scans the Thumb function sources linearly, tracking registers that hold a
RAM address (EWRAM 0x02xxxxxx / IWRAM 0x03xxxxxx, from `ldr rX, =...` with a
number or a const.inc name) and small constants, through mov / add.  Every
load/store through such a register is recorded with its absolute address,
width (b/h/w), direction and function.  The tracking is approximate (no
control flow: state survives labels, r0-r3 die at calls), good enough to
see fields and who touches them.

  python3 tools/ram_inventory.py [--json PATH] [--md PATH] [--base 0x...]

Default output: tmp/ram_inventory.json and tmp/ram_inventory.md (per base
literal: uses, functions, fields at base+offset with widths and R/W)."""

import argparse
import collections
import glob
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

FUNC_DIR = os.path.join(paths.ASM_DIR, 'func')
CONST = os.path.join(paths.ASM_DIR, 'const.inc')
REG = r'(r\d+|sl|fp|ip|sp|lr|pc)'
ALIAS = {'sl': 'r10', 'fp': 'r11', 'ip': 'r12'}
LDR_LIT = re.compile(rf'^\s*ldr\s+{REG},\s*=\s*(.+?)\s*(@.*)?$')
MEM = re.compile(rf'^\s*(ldr|str)(sb|sh|b|h)?\s+{REG},\s*\[{REG}(?:,\s*(#?-?\w+|{REG}))?\]')
MOVS_IMM = re.compile(rf'^\s*movs?\s+{REG},\s*#(-?\d+|0x[0-9A-Fa-f]+)\s*$')
MOV_REG = re.compile(rf'^\s*movs?\s+{REG},\s*{REG}\s*$')
ADD3 = re.compile(rf'^\s*adds?\s+{REG},\s*{REG},\s*(#(-?\w+)|{REG})\s*$')
ADD2 = re.compile(rf'^\s*adds?\s+{REG},\s*(#(-?\w+)|{REG})\s*$')
LSL = re.compile(rf'^\s*lsls?\s+{REG},\s*{REG},\s*#(\d+)\s*$')
DEST = re.compile(rf'^\s*[a-z]+\w*\s+{REG}\b')
NO_DEST = ('str', 'cmp', 'cmn', 'tst', 'b', 'bl', 'bx', 'push', 'pop', 'stm', 'nop', '.')


def r(name: str) -> str:
    return ALIAS.get(name, name)


def is_ram(v: int) -> bool:
    return 0x02000000 <= v < 0x02040000 or 0x03000000 <= v < 0x03008000


def consts() -> dict:
    """Numeric .equ values of const.inc (simple 'Name + N' expressions)."""
    vals = {}
    for name, expr in re.findall(r'^\.equ\s+(\w+),\s*([^@\n]+)', open(CONST).read(), re.M):
        try:
            vals[name] = int(eval(expr, {}, dict(vals)))
        except Exception:
            pass
    return vals


def value(expr: str, cv: dict):
    expr = expr.strip()
    try:
        return int(expr, 0)
    except ValueError:
        pass
    try:
        return int(eval(expr, {}, dict(cv)))
    except Exception:
        return None


def scan(path: str, cv: dict, out: list, lits: list) -> None:
    func = os.path.basename(path)[:-2]
    addr, num = {}, {}
    for line in open(path):
        s = line.split('@')[0].rstrip()
        if not s.strip() or s.strip().startswith(('.file', '.thumb', '#')):
            continue
        if re.match(r'^\.?\w+:', s):
            continue                        # labels: keep the state (approximation)
        m = LDR_LIT.match(s)
        if m:
            d, v = r(m[1]), value(m[2], cv)
            addr.pop(d, None), num.pop(d, None)
            if v is not None and is_ram(v):
                addr[d] = (v, v)
                lits.append((v, func))
            elif v is not None and 0 <= v < 0x10000:
                num[d] = v
            continue
        m = MEM.match(s)
        if m:
            op, sz, t, b, idx = m[1], m[2] or '', r(m[3]), r(m[4]), m[5]
            if b in addr:
                if idx is None:
                    off = 0
                elif idx.startswith('#'):
                    off = int(idx[1:], 0)
                elif r(idx) in num:
                    off = num[r(idx)]
                else:
                    off = None
                width = {'': 'w', 'b': 'b', 'sb': 'b', 'h': 'h', 'sh': 'h'}[sz]
                lit, a = addr[b]
                out.append((lit, None if off is None else a + off - lit, width, 'R' if op == 'ldr' else 'W', func))
            if op == 'ldr':
                addr.pop(t, None), num.pop(t, None)
            continue
        m = MOVS_IMM.match(s)
        if m:
            d = r(m[1])
            addr.pop(d, None)
            num[d] = int(m[2], 0)
            continue
        m = MOV_REG.match(s)
        if m:
            d, src = r(m[1]), r(m[2])
            a, v = addr.get(src), num.get(src)
            addr.pop(d, None), num.pop(d, None)
            if a is not None:
                addr[d] = a
            if v is not None:
                num[d] = v
            continue
        m = ADD3.match(s)
        if m:
            d, a = r(m[1]), r(m[2])
            k = int(m[4], 0) if m[4] else (num.get(r(m[5])) if m[5] else None)
            other = r(m[5]) if m[5] else None
            na = addr.get(a, addr.get(other) if other else None)
            nk = k if a in addr else (num.get(a) if other in addr else None)
            addr.pop(d, None), num.pop(d, None)
            if na is not None and nk is not None:
                addr[d] = (na[0], na[1] + nk)
            continue
        m = ADD2.match(s)
        if m:
            d = r(m[1])
            k = int(m[3], 0) if m[3] else num.get(r(m[4]))
            if d in addr and k is not None:
                addr[d] = (addr[d][0], addr[d][1] + k)
            elif m[4] and r(m[4]) in addr and d in num:
                lit, a = addr[r(m[4])]
                addr[d] = (lit, a + num.pop(d))
            else:
                addr.pop(d, None), num.pop(d, None)
            continue
        m = LSL.match(s)
        if m:
            d, src = r(m[1]), r(m[2])
            v = num.get(src)
            addr.pop(d, None), num.pop(d, None)
            if v is not None:
                num[d] = (v << int(m[3])) & 0xFFFFFFFF
            continue
        word = s.split()[0] if s.split() else ''
        if word.startswith('bl'):
            for k in ('r0', 'r1', 'r2', 'r3', 'r12'):
                addr.pop(k, None), num.pop(k, None)
            continue
        if word.startswith(NO_DEST):
            continue
        m = DEST.match(s)
        if m:
            d = r(m[1])
            addr.pop(d, None), num.pop(d, None)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--json', default=os.path.join(paths.ROOT, 'tmp', 'ram_inventory.json'))
    ap.add_argument('--md', default=os.path.join(paths.ROOT, 'tmp', 'ram_inventory.md'))
    args = ap.parse_args()
    cv = consts()
    acc, lits = [], []
    for p in sorted(glob.glob(os.path.join(FUNC_DIR, '*.S'))):
        scan(p, cv, acc, lits)
    uses = collections.Counter(v for v, _ in lits)
    funcs = collections.defaultdict(set)
    for v, f in lits:
        funcs[v].add(f)
    fields = collections.defaultdict(lambda: collections.defaultdict(lambda: collections.Counter()))
    ffuncs = collections.defaultdict(lambda: collections.defaultdict(set))
    for base, off, width, rw, f in acc:
        a = base + off if off is not None else None
        key = a if a is not None else ('?', base)
        fields[key][width][rw] += 1
        ffuncs[key][rw].add(f)
    data = {'literals': {f'0x{v:08X}': {'uses': n, 'functions': sorted(funcs[v])} for v, n in uses.most_common()},
            'accesses': {(f'0x{k:08X}' if isinstance(k, int) else f'?+0x{k[1]:08X}'):
                         {'widths': {w: dict(c) for w, c in fields[k].items()},
                          'readers': sorted(ffuncs[k]['R']), 'writers': sorted(ffuncs[k]['W'])}
                         for k in sorted(fields, key=lambda k: k if isinstance(k, int) else k[1])}}
    with open(args.json, 'w') as f:
        json.dump(data, f, indent=1)
    # markdown: per base literal, the fields accessed from it
    by_base = collections.defaultdict(lambda: collections.defaultdict(lambda: [collections.Counter(), set(), set()]))
    for base, off, width, rw, f in acc:
        e = by_base[base][off if off is not None else '?']
        e[0][f'{width}{rw}'] += 1
        (e[1] if rw == 'R' else e[2]).add(f)
    lines = ['# RAM inventory (generated by tools/ram_inventory.py; approximate)', '']
    for v, n in uses.most_common():
        lines.append(f'## 0x{v:08X}: {n} literal uses in {len(funcs[v])} functions')
        offs = by_base.get(v, {})
        for off in sorted(offs, key=lambda o: (-1 if o == '?' else o)):
            c, rd, wr = offs[off]
            o = '?' if off == '?' else f'+0x{off:X}'
            lines.append(f'- {o}: ' + ' '.join(f'{k}x{n}' for k, n in sorted(c.items()))
                         + f'; read by {len(rd)}, written by {len(wr)}'
                         + (f' (writers: {", ".join(sorted(wr)[:4])}{"..." if len(wr) > 4 else ""})' if wr else ''))
        lines.append('')
    with open(args.md, 'w') as f:
        f.write('\n'.join(lines) + '\n')
    print(f'{len(uses)} RAM literals, {len(acc)} accesses -> {args.md}, {args.json}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

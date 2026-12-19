"""Give asmlift's C the src/include/gba/gba.h hardware names.

asmlift prints a hardware access as `*(u16 *)67108884`.  Two rewrites:
  exact(text)  -> `*(u16 *)&REG_BG1HOFS`: same type and (non-)volatility, so the compiler
                  sees the same expression (codegen-neutral);
  plain(text)  -> `REG_BG1HOFS` where the access has the register's own width (u16 for a
                  vu16 register): adds `volatile` where asmlift had none, so a caller re-checks it
                  against the target.
Addresses inside the memory regions (VRAM, OBJ_VRAM, PLTT, OBJ_PLTT, OAM) become
`&VRAM[0x40]`-style lvalues, in both forms type-preserving.
"""

import functools
import os
import re

from gxda import paths

GBA_H = os.path.join(paths.INCLUDE_DIR, 'gba', 'gba.h')
REG = re.compile(r'^#define (REG_\w+)\s+\(\*\((vu8|vu16|vu32) \*\)(0x[0-9A-Fa-f]+)\)', re.M)
REGION = re.compile(r'^#define (\w+)\s+\(\*\(u8 ?\(\*\)\[\]\)(0x[0-9A-Fa-f]+)\)', re.M)
ACCESS = re.compile(r'\*\((?P<cv>(?:const |volatile )*)(?P<t>[us](?:8|16|32)) \*\)\s*(?P<n>0x[0-9A-Fa-f]+|\d+)\b')
REGION_SIZES = {'VRAM': 0x10000, 'OBJ_VRAM': 0x8000, 'PLTT': 0x200, 'OBJ_PLTT': 0x200, 'OAM': 0x400, 'SRAM': 0x10000}


@functools.lru_cache(maxsize=None)
def tables():
    """({address: (REG_name, access type)}, [(base, region name)] highest base first)."""
    text = open(GBA_H).read()
    regs = {}
    for name, vt, addr in REG.findall(text):
        regs.setdefault(int(addr, 16), (name, vt[1:]))    # first name wins (DMAxCNT before CNT_L)
    regions = sorted(((int(a, 16), n) for n, a in REGION.findall(text) if n in REGION_SIZES), reverse=True)
    return regs, regions


def _name(addr):
    regs, regions = tables()
    if addr in regs:
        return regs[addr][0], 0
    for base, n in regions:
        if base <= addr < base + REGION_SIZES[n]:
            return n, addr - base
    return None, None


def exact(text: str) -> str:
    def sub(m):
        n, off = _name(int(m['n'], 0))
        if n is None:
            return m[0]
        lv = f'&{n}' if n.startswith('REG_') or off == 0 else f'&{n}[0x{off:X}]'
        return f'*({m["cv"]}{m["t"]} *){lv}'
    return ACCESS.sub(sub, text)


def plain(text: str) -> str:
    regs, _ = tables()
    byname = {n: a for a, (n, _) in regs.items()}
    # exact()'s register form back to numbers first, so this works on either
    text = re.sub(r'\*\(((?:const |volatile )*[us](?:8|16|32)) \*\)&(REG_\w+)\b',
                  lambda m: f'*({m[1]} *){byname[m[2]]}' if m[2] in byname else m[0], text)
    def sub(m):
        addr = int(m['n'], 0)
        if addr in regs and regs[addr][1] == m['t'] and m['cv'] in ('', 'volatile '):
            return regs[addr][0]
        return m[0]
    return exact(ACCESS.sub(sub, text))


# an integer constant spelled as hex or as a shift (`0x06000140`, `224 << 20`)
LITERAL = re.compile(r'(?<![\w.])(?:(?P<hex>0x0[4-9A-Ea-e][0-9A-Fa-f]{6})|\((?P<a>\d+) << (?P<b>\d+)\)|(?P<a2>\d+) << (?P<b2>\d+))(?![\w.])')


# a decimal address, alone or with a small offset folded in: `67108936`, `(67108946 - 14)`
DECIMAL = re.compile(r'(?<![\w.])(?:\((?P<n>\d{8,9}) (?P<op>[-+]) (?P<k>\d+)\)|(?P<m>\d{8,9}))(?![\w.])')


def addresses(text: str) -> str:
    """Integer constants that are hardware addresses (outside the *(T *)N accesses exact() and
    plain() handle) as `(u32)&NAME` / `(u32)&NAME[0xOFF]`, the same integer value, then
    `(T *)(u32)&X` as `(T *)&X`."""
    def sub(m):
        if m['hex']:
            addr = int(m['hex'], 16)
        else:
            a, b = (m['a'], m['b']) if m['a'] else (m['a2'], m['b2'])
            addr = int(a) << int(b)
        n, off = _name(addr)
        if n is None:
            return m[0]
        return f'(u32)&{n}' if n.startswith('REG_') or off == 0 else f'(u32)&{n}[0x{off:X}]'
    text = LITERAL.sub(sub, text)

    def dec(m):
        addr = int(m['m']) if m['m'] else int(m['n']) + (int(m['k']) if m['op'] == '+' else -int(m['k']))
        if not 0x04000000 <= addr < 0x0E010000:
            return m[0]
        n, off = _name(addr)
        if n is None:
            return m[0]
        return f'(u32)&{n}' if n.startswith('REG_') or off == 0 else f'(u32)&{n}[0x{off:X}]'
    text = DECIMAL.sub(dec, text)
    return re.sub(r'(\((?:const |volatile )*\w+ \*\))\(u32\)&', r'\1&', text)

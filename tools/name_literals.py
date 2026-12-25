#!/usr/bin/env python3
"""Replace raw ROM-address literals with labels.

Every raw 0x08xxxxxx / 0x09xxxxxx value in pool literals (`ldr rX, =...`)
and `.word` lists of the hand-written sources (src/asm/func,
src/asm/data) is resolved against the symbols of tmp/rebuilt.elf (run
`make` first):
  - a label at that address -> the label;
  - an odd value in the code region -> <function>+1 / <label> + 0xNN + 1
    style Thumb entry;
  - otherwise the nearest label before it -> `label + 0xNN` (data inside a
    labelled object), unless the target is past the end of that object (a
    string's terminator, a palette's 32 bytes): then `next - 0xN` when the
    next label is at most 16 bytes on (1-based tables), else left raw.
Generated names (F_*, L_*, D_*) lose to semantic labels at the same
address.  With --label-strings, targets that are the start of a string in
the text sources (src/asm/data/text/*.S) first get a `str_<slug>` label
there (the string addresses come from one build with a temporary label on
every string line).  Values with no label within --max-offset bytes before them are
left raw and listed.  Bytes never change; run `make verify` afterwards.

With --hardware, raw I/O register, palette RAM, VRAM and OAM addresses
(0x04000000-0x040003FF, 0x05, 0x06, 0x07) become the names / bases of
src/asm/gba.inc instead (REG_DISPCNT, OBJ_PLTT + 0x40, VRAM + 0x4040 ...).

  python3 tools/name_literals.py [--dry-run] [--max-offset N] [--label-strings]
  python3 tools/name_literals.py --hardware [--dry-run]
  python3 tools/name_literals.py --ram [--dry-run]   (exact RAM names of const.inc)
  python3 tools/name_literals.py --placeholders      (UnkRam_<ADDR> for the rest)
  python3 tools/name_literals.py --cards [--dry-run] (card ids -> CARD_<slug>)
  python3 tools/name_literals.py --fields [--dry-run] (offsets into RAM blocks)

--placeholders gives every RAM literal still raw an `UnkRam_<ADDR>` name in
the marked "unidentified" section of const.inc (regenerated each time), then
runs --ram.  --ram prefers a real name over an UnkRam_ one at the same
address and rewrites UnkRam_ uses to it, so approving a name is: add its
.equ, rerun --placeholders (drops the placeholder), done."""

import json
import argparse
import bisect
import glob
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

ELF = os.path.join(paths.ROOT, 'tmp', 'rebuilt.elf')
CODE_END = 0x080F2710           # end of the Thumb/ARM code region (sound tables follow)
GENERATED = re.compile(r'^(F|L|D)_[0-9A-F]{8,9}$')
LITERAL = re.compile(r'(=\s*)(0x0[89][0-9A-Fa-f]{6})\b')
WORD_LINE = re.compile(r'^(\s*\.word\s+)(.*)$')
RAW = re.compile(r'^0x0[89][0-9A-Fa-f]{6}$')


def symbols() -> tuple[list, list]:
    out = subprocess.run(['arm-none-eabi-nm', '-n', ELF], capture_output=True, text=True, check=True).stdout
    best = {}
    for line in out.splitlines():
        parts = line.split()
        if len(parts) != 3 or parts[1] not in 'tTdDbB':
            continue
        addr, name = int(parts[0], 16), parts[2]
        if name.startswith(('.L', '$', 'zz_')) or not 0x08000000 <= addr < 0x0A000000:
            continue
        rank = 1 if GENERATED.match(name) else 0
        if addr not in best or rank < best[addr][0]:
            best[addr] = (rank, name)
    addrs = sorted(best)
    return addrs, [best[a][1] for a in addrs]


TEXT_GLOB = os.path.join(paths.ASM_DIR, 'data', 'text', '*.S')
STRING_LINE = re.compile(r'^\s+\.(?:asciz|sjis)\s+"(.*)"')


def _string_lines() -> dict:
    """{address: (path, line index)} of every string line in the text
    sources, from a build with a temporary label on each."""
    saved = {p: open(p).read() for p in glob.glob(TEXT_GLOB)}
    try:
        for k, (p, text) in enumerate(saved.items()):
            out = []
            for i, line in enumerate(text.split('\n')):
                if STRING_LINE.match(line):
                    out.append(f'zz_str_{k}_{i}:')
                out.append(line)
            with open(p, 'w') as f:
                f.write('\n'.join(out))
        subprocess.run(['make', 'reassemble'], cwd=paths.ROOT, capture_output=True, check=True)
        nm = subprocess.run(['arm-none-eabi-nm', ELF], capture_output=True, text=True, check=True).stdout
    finally:
        for p, text in saved.items():
            with open(p, 'w') as f:
                f.write(text)
    keys = list(saved)
    found = {}
    for line in nm.splitlines():
        a, _, n = line.split()
        if n.startswith('zz_str_'):
            k, i = n[7:].split('_')
            found[int(a, 16)] = (keys[int(k)], int(i))
    return found


def label_strings(targets: set) -> int:
    """Add str_<slug> labels at the targeted strings; returns how many."""
    from gxda import slug
    lines = _string_lines()
    want = {}
    for t in targets:
        if t in lines:
            want.setdefault(lines[t][0], set()).add(lines[t][1])
    taken = set()
    for p in glob.glob(os.path.join(paths.ASM_DIR, '**', '*.S'), recursive=True):
        taken |= set(re.findall(r'^(\w+):', open(p).read(), re.M))
    n = 0
    for p, idx in want.items():
        L = open(p).read().split('\n')
        for i in sorted(idx, reverse=True):
            if re.match(r'^\w+:', L[i - 1]):
                continue
            base = 'str_' + slug.unique_slugs([STRING_LINE.match(L[i])[1]], strip_escapes=True)[0][:40].rstrip('_')
            lab, k = base, 2
            while lab in taken:
                lab, k = f'{base}_{k}', k + 1
            taken.add(lab)
            L.insert(i, lab + ':')
            n += 1
        with open(p, 'w') as f:
            f.write('\n'.join(L))
    return n


STRING_LABEL = re.compile(r'^(str_|card_name_|card_desc_|help_text_|text_\d|roster_|blank_string|quote_|rank_title_)')
_ROM = None


def _outside(name: str, addr: int, off: int) -> bool:
    """True when the target lies past the end of the labelled object:
    beyond a string's terminator, or 32+ bytes into a single palette."""
    global _ROM
    if STRING_LABEL.match(name) and not name.endswith(('_offsets', '_table', '_ptrs', '_index', '_tables')):
        if _ROM is None:
            _ROM = open(paths.ROM_PATH, 'rb').read()
        a = addr - paths.ROM_BASE
        return off > _ROM.index(b'\0', a) - a
    return bool(re.search(r'_pal(_\w+)?$', name)) and off >= 32


def resolve(v: int, addrs: list, names: list, max_off: int) -> str | None:
    thumb = v & 1 and v < CODE_END
    t = v - 1 if thumb else v
    i = bisect.bisect_right(addrs, t) - 1
    if i < 0:
        return None
    off = t - addrs[i]
    if off > max_off or (off and _outside(names[i], addrs[i], off)):
        # just before the next label (a table indexed from 1, alignment)
        if i + 1 < len(addrs) and 0 < addrs[i + 1] - t <= 16 and not thumb:
            return f'{names[i + 1]} - 0x{addrs[i + 1] - t:X}'
        return None
    total = off + (1 if thumb else 0)
    return names[i] if total == 0 else (f'{names[i]}+1' if off == 0 else f'{names[i]} + 0x{total:X}')


GBA_INC = os.path.join(paths.ASM_DIR, 'gba.inc')
HW_LITERAL = re.compile(r'(=\s*)(0x0[4-7][0-9A-Fa-f]{6})\b')
BASES = [('OAM', 0x07000000, 0x400), ('OBJ_VRAM', 0x06010000, 0x8000), ('VRAM', 0x06000000, 0x10000),
         ('OBJ_PLTT', 0x05000200, 0x200), ('PLTT', 0x05000000, 0x200)]


def hardware_name(v: int, regs: dict) -> str | None:
    if 0x04000000 <= v < 0x04000400:
        if v in regs:
            return regs[v]
        below = max((a for a in regs if a < v), default=None)
        return f'{regs[below]} + {v - below}' if below is not None and v - below < 4 else None
    for name, base, size in BASES:
        if base <= v < base + size:
            return name if v == base else f'{name} + 0x{v - base:X}'
    return None


def hardware(dry_run: bool) -> int:
    regs = {int(v, 16): n for n, v in re.findall(r'^\.equ\s+(REG_\w+),\s*(0x[0-9A-Fa-f]+)', open(GBA_INC).read(), re.M)}
    done, left = 0, {}

    def sub(m):
        nonlocal done
        r = hardware_name(int(m[2], 16), regs)
        if r is None:
            left[m[2]] = left.get(m[2], 0) + 1
            return m[0]
        done += 1
        return m[1] + r
    for path in files():
        if os.path.exists(path):
            text = open(path).read()
            new = HW_LITERAL.sub(sub, text)
            if new != text and not dry_run:
                with open(path, 'w') as f:
                    f.write(new)
    print(f'{done} hardware literals named; {sum(left.values())} left raw ({len(left)} values)')
    for v, n in sorted(left.items(), key=lambda kv: -kv[1])[:20]:
        print(f'  {v}: {n}')
    return 0


RAM_LITERAL = re.compile(r'(=\s*)(0x0[23][0-9A-Fa-f]{6})\b')


def _word_items(line: str, fn) -> str:
    """Apply fn to each item of a `.word` line (comment kept)."""
    m = WORD_LINE.match(line)
    if not m or line.lstrip().startswith('@'):
        return line
    body, _, comment = m[2].partition('@')
    items = [fn(x.strip()) for x in body.split(',')]
    return m[1] + ', '.join(items) + (('   @' + comment) if comment else '')


def ram(dry_run: bool) -> int:
    """Literals equal to a RAM name of const.inc -> that name; inside a
    block with a known size (`.equ <NAME>_SIZE`) -> `Block + 0xNN`."""
    text = open(os.path.join(paths.ASM_DIR, 'const.inc')).read() + open(GBA_INC).read()
    names, blocks = {}, []
    for n, v in re.findall(r'^\.equ\s+(\w+),\s*(0x0[23][0-9A-Fa-f]{6})\b', text, re.M):
        if int(v, 16) not in names or names[int(v, 16)].startswith('UnkRam_'):
            names[int(v, 16)] = n
    sizes = dict(re.findall(r'^\.equ\s+(\w+)_SIZE,\s*(0x[0-9A-Fa-f]+)', text, re.M))
    for v, n in names.items():     # blocks with a known size: <Name> + <NAME>_SIZE
        key = re.sub(r'(?<!^)(?=[A-Z])', '_', n).upper()
        if key in sizes:
            blocks.append((v, v + int(sizes[key], 16), n))
    done = 0

    def sub(m):
        nonlocal done
        v = int(m[2], 16)
        n = names.get(v) if _is_ram(v) else None
        if n is None and _is_ram(v):
            n = next((f'{b} + 0x{v - lo:X}' for lo, hi, b in blocks if lo < v < hi), None)
        if n is None:
            return m[0]
        done += 1
        return m[1] + n
    def sub_word(x: str) -> str:
        m = re.match(r'^0x0[23][0-9A-Fa-f]{6}$', x)
        return sub(re.match(r'()(.*)', x)).lstrip() if m else x

    stale = {f'UnkRam_{v:08X}': n for v, n in names.items() if not n.startswith('UnkRam_')}
    for path in files():
        if os.path.exists(path):
            text = open(path).read()
            new = RAM_LITERAL.sub(sub, text)
            new = '\n'.join(_word_items(line, lambda x: sub_word(x)) for line in new.split('\n'))
            new = re.sub(r'\bUnkRam_[0-9A-F]{8}\b', lambda m: stale.get(m[0], m[0]), new)
            if new != text and not dry_run:
                with open(path, 'w') as f:
                    f.write(new)
    print(f'{done} RAM literals named')
    return 0


def _is_ram(v: int) -> bool:
    return 0x02000000 <= v < 0x02040000 or 0x03000000 <= v < 0x03008000


UNK_START = '@ ---- unidentified RAM (tools/name_literals.py --placeholders; replace with real names after review) ----'
UNK_END = '@ ---- end of unidentified RAM ----'


def placeholders(dry_run: bool) -> int:
    path = os.path.join(paths.ASM_DIR, 'const.inc')
    text = open(path).read()
    at = None
    if UNK_START in text:
        at = text.index(UNK_START)
        text = text[:at] + text[text.index(UNK_END) + len(UNK_END) + 1:]
    known = {int(v, 16) for v in re.findall(r'^\.equ\s+\w+,\s*(0x0[23][0-9A-Fa-f]{6})\b', text + open(GBA_INC).read(), re.M)}
    used = set()
    for p in files():
        if os.path.exists(p):
            t = open(p).read()
            used |= {int(v, 16) for v in RAM_LITERAL.findall(t) for v in [v[1]]}
            for line in t.split('\n'):
                m = WORD_LINE.match(line)
                if m:
                    used |= {int(x.strip(), 16) for x in m[2].partition('@')[0].split(',')
                             if re.match(r'^0x0[23][0-9A-Fa-f]{6}$', x.strip())}
            used |= {int(v, 16) for v in re.findall(r'\bUnkRam_([0-9A-F]{8})\b', t)}
    # the C files link against the placeholders too (`extern u8 UnkRam_X[];`)
    for p in glob.glob(os.path.join(paths.C_DIR, '**', '*.c'), recursive=True):
        used |= {int(v, 16) for v in re.findall(r'\bUnkRam_([0-9A-F]{8})\b', open(p).read())}
    new = sorted(v for v in used - known if _is_ram(v))
    for p in files():      # earlier placeholders for values that are not RAM addresses -> numbers again
        if os.path.exists(p):
            t = open(p).read()
            u = re.sub(r'\bUnkRam_([0-9A-F]{8})\b', lambda m: m[0] if _is_ram(int(m[1], 16)) else f'0x{m[1]}', t)
            if u != t and not dry_run:
                with open(p, 'w') as f:
                    f.write(u)
    block = [UNK_START] + [f'.equ UnkRam_{v:08X}, 0x{v:08X}' for v in new] + [UNK_END]
    if not dry_run:
        with open(path, 'w') as f:
            if at is None:
                f.write(text.rstrip('\n') + '\n\n' + '\n'.join(block) + '\n')
            else:       # in place
                f.write(text[:at] + '\n'.join(block) + '\n' + text[at:])
    print(f'{len(new)} UnkRam_ placeholders')
    return ram(dry_run)


POOL = re.compile(r'^(\s*ldr\s+(r\d+),\s*=)(0x[0-9A-Fa-f]+|\d+)(\s*(?:@.*)?)$')


def card_use(lines: list, i: int, reg: str, calls: dict) -> bool:
    """Whether the value loaded into REG at line I is used as a card id: the
    next instruction reading REG is a cmp, or a call (before REG changes) to a
    function src/data/call_enums.jsonc says takes a card in REG."""
    for t in lines[i + 1:i + 9]:
        t = t.split('@')[0].strip()
        if not t or t.endswith(':'):
            return False
        m = re.match(r'bl\s+(\w+)', t)
        if m:
            return calls.get(m[1], {}).get(reg) == 'card'
        if re.match(rf'cmp\s+(?:\w+,\s*)?{reg}\b|cmp\s+{reg},', t):
            return True
        if re.search(rf'\b{reg}\b', t) or t.startswith(('b', 'pop', 'bx', '.')):
            return False
    return False


def cards(dry_run: bool) -> int:
    """Card ids in pool literals -> CARD_<slug> (generated card_enums.inc)."""
    from gxda import jsonc
    from gxda.card_tables import card_name, _names, _slug, CUT_JSON
    fwd, _ = _names()
    ords = {c['ordinal'] for c in json.load(open(paths.CARD_JSON))} | {c['ordinal'] for c in json.load(open(CUT_JSON))}
    calls = jsonc.load_jsonc(os.path.join(paths.DATA_DIR, 'call_enums.jsonc'))
    n = 0
    for path in glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True):
        lines = open(path).read().split('\n')
        changed = False
        for i, l in enumerate(lines):
            m = POOL.match(l)
            if m and int(m[3], 0) in ords and card_use(lines, i, m[2], calls):
                lines[i] = m[1] + card_name(_slug(fwd, int(m[3], 0))) + m[4]
                changed, n = True, n + 1
        if changed and not dry_run:
            open(path, 'w').write('\n'.join(lines))
    print(f'{n} card literals named')
    return 0


ADD_OPS = re.compile(r'^adds?\s+(\w+),\s*(\w+)(?:,\s*(\w+))?$')


def _writes(line: str) -> str | None:
    """The register an instruction line writes, if any."""
    m = re.match(r'([a-z]+)\w*\s+(\w+),', line)
    if m and not line.startswith(('str', 'cmp', 'cmn', 'tst')):
        return m[2]
    return None


def field_offsets(lines: list, ram_names: dict, ram_values: dict, offsets: dict, strides: dict = None) -> list:
    """[(line index, new literal)] for `ldr rO, =N` whose N is added to a register holding
    a RAM block's address (`ldr rB, =Block`, a few lines before, not changed since):
    `Name - Block` when Block + N has a real RAM name, else `Block_<field>` when a field of
    Block's struct starts at N (`STRIDE * k + Block_<field>` in element k of a block declared
    as an array, STRIDES: {block: (stride name, stride, count)}), else `UnkRam_X - Block`."""
    strides = strides or {}

    def field(blk, n):
        if n in offsets.get(blk, {}):
            return offsets[blk][n]
        if blk in strides:
            name, size, count = strides[blk]
            k, off = divmod(n, size)
            if 0 < k < count and off in offsets.get(blk, {}):
                return f'{name} + {offsets[blk][off]}' if k == 1 else f'{name} * {k} + {offsets[blk][off]}'
        return None

    # like tools/ram_inventory.py: no control flow (a register keeps its block across
    # labels inside the function), r0-r3/r12 die at calls, `mov` copies
    base, out = {}, []
    for i, raw in enumerate(lines):
        s = raw.split('@')[0].strip()
        if not s:
            continue
        if re.match(r'[A-Za-z_]\w*:', s):      # a global label: another function's entry
            base = {}
            continue
        if s.startswith(('bl ', 'bx ')):
            for r in ('r0', 'r1', 'r2', 'r3', 'r12', 'ip'):
                base.pop(r, None)
            continue
        m = re.match(r'movs?\s+(\w+),\s*(\w+)$', s)
        if m and not m[2].startswith('#'):
            base[m[1]] = base.get(m[2])
            continue
        m = re.match(r'ldr\s+(\w+),\s*=\s*([A-Za-z_]\w*)$', s)
        if m:
            base[m[1]] = m[2] if m[2] in ram_values else None
            continue
        m = POOL.match(raw)
        if m and not raw.lstrip().startswith('@'):
            reg, n = m[2], int(m[3], 0)
            changed = set()
            for t in lines[i + 1:i + 7]:
                t = t.split('@')[0].strip()
                if not t or t.endswith(':') or t.startswith(('b', 'pop')) and not t.startswith('bic'):
                    break   # the add follows the load directly in agbcc's output
                a = ADD_OPS.match(t)
                srcs = ([a[2], a[3]] if a and a[3] else [a[1], a[2]]) if a else []
                if reg in srcs:
                    other = [x for x in srcs if x != reg]
                    blk = base.get(other[0]) if other and other[0] not in changed else None
                    if blk:
                        target = ram_values[blk] + n
                        name = ram_names.get(target)
                        f = field(blk, n)
                        if name and name != blk and not (f and name.startswith('UnkRam_')):
                            out.append((i, f'{name} - {blk}'))
                        elif f:
                            out.append((i, f))
                    break
                if re.search(rf'\b{reg}\b', t):
                    break
                w = _writes(t)
                if w:
                    changed.add(w)
            base[reg] = None
            continue
        w = _writes(s)
        if w:
            base[w] = None
    return out


MEM = re.compile(r'(ldr|str)(b|h|sb|sh)?\s+(\w+),\s*\[(\w+)(?:,\s*#(\d+|0x[0-9A-Fa-f]+))?\]$')


def _const(text: str, values: dict):
    """The value of a literal spelled as a number, a name or `A - B` (else None)."""
    try:
        return int(text, 0)
    except ValueError:
        pass
    m = re.fullmatch(r'(\w+)\s*-\s*(\w+)', text)
    if m and m[1] in values and m[2] in values:
        return values[m[1]] - values[m[2]]
    return values.get(text)


def field_masks(lines: list, ram_values: dict, values: dict, bits: dict) -> list:
    """[(line index, new literal)] for `ldr rM, =N` ANDed with a value loaded from (or stored
    back to) a bitfield's storage unit of a RAM block (`Block + k`, tracked as in
    field_offsets), N being one bitfield's mask (`<Struct>_<field>_MASK`) or its complement
    (`~...`, the write side)."""
    base, const, src, out = {}, {}, {}, []

    def unit(blk_k, imm, size):
        if not blk_k:
            return None
        blk, k = blk_k
        for usize, lsb, mask, name in bits.get(blk, {}).get(k + imm, ()):
            yield usize, mask, name

    def name_for(v, cands):
        for usize, mask, name in cands:
            full = (1 << usize * 8) - 1
            if v == mask:
                return f'{name}_MASK'
            if v == ~mask & 0xFFFFFFFF:
                return f'~{name}_MASK'
            if usize < 4 and v == ~mask & full:
                return f'0x{full:X} & ~{name}_MASK'
        return None

    def kill(r):
        base.pop(r, None), const.pop(r, None), src.pop(r, None)

    for i, raw in enumerate(lines):
        s = raw.split('@')[0].strip()
        if not s:
            continue
        if re.match(r'[A-Za-z_]\w*:', s):
            base, const, src = {}, {}, {}
            continue
        if s.startswith(('bl ', 'bx ')):
            for r in ('r0', 'r1', 'r2', 'r3', 'r12', 'ip'):
                kill(r)
            continue
        m = re.match(r'movs?\s+(\w+),\s*(\w+)$', s)
        if m and not m[2].startswith('#'):
            base[m[1]], const[m[1]], src[m[1]] = base.get(m[2]), const.get(m[2]), src.get(m[2])
            continue
        m = re.match(r'ldr\s+(\w+),\s*=\s*(.+?)$', s)
        if m:
            reg, text = m[1], m[2]
            kill(reg)
            if text in ram_values:
                base[reg] = (text, 0)
                continue
            v = _const(text, values)
            if v is None:
                continue
            const[reg] = v
            if POOL.match(raw):
                for t in lines[i + 1:i + 9]:
                    t = t.split('@')[0].strip()
                    if not t or t.endswith(':') or t.startswith(('b', 'pop')) and not t.startswith('bic'):
                        break
                    a = re.match(r'ands?\s+(\w+),\s*(\w+)$', t)
                    if a and reg in (a[1], a[2]):
                        other = a[2] if a[1] == reg else a[1]
                        lit = name_for(v, list(unit(*src[other], 0))) if src.get(other) else None
                        if lit is None:     # the AND result stored back
                            for u in lines[i + 1:i + 14]:
                                u = u.split('@')[0].strip()
                                st = MEM.match(u)
                                if st and st[1] == 'str' and st[3] == a[1]:
                                    lit = name_for(v, list(unit(base.get(st[4]), int(st[5] or '0', 0), 0)))
                                    break
                                if u.endswith(':') or u.startswith(('b', 'pop')) and not u.startswith('bic'):
                                    break
                        if lit:
                            out.append((i, lit))
                        break
            continue
        m = MEM.match(s)
        if m:
            if m[1] == 'ldr':
                kill(m[3])
                if base.get(m[4]):
                    src[m[3]] = (base[m[4]], int(m[5] or '0', 0))
            continue
        m = re.match(r'adds?\s+(\w+),\s*(\w+)(?:,\s*(\w+|#\w+))?$', s)
        if m:
            d, x, y = (m[1], m[2], m[3]) if m[3] else (m[1], m[1], m[2])
            bx, by = base.get(x), base.get(y)
            cx = const.get(x)
            cy = int(y[1:], 0) if y.startswith('#') else const.get(y)
            nb = (bx[0], bx[1] + cy) if bx and cy is not None else (by[0], by[1] + cx) if by and cx is not None else None
            kill(d)
            if nb:
                base[d] = nb
            continue
        m = re.match(r'(ands?|orrs?|bics?)\s+(\w+),', s)
        if m:       # the field unit's value is still being worked on
            keep = src.get(m[2])
            kill(m[2])
            if keep:
                src[m[2]] = keep
            continue
        w = _writes(s)
        if w:
            kill(w)
    return out


def masks(dry_run: bool) -> int:
    """Bitfield masks ANDed with a tracked RAM block's field -> <Struct>_<field>_MASK names."""
    from gxda import structs
    import ram_inventory
    cv = ram_inventory.consts()
    ram_values = {n: v for n, v in cv.items() if _is_ram(v)}
    structs.write()
    values = dict(cv)
    for names in structs.offsets().values():
        values.update({n: off for off, n in names.items()})
    bits = structs.bitfields()
    done = 0
    for path in sorted(glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True)):
        lines = open(path).read().split('\n')
        hits = same_pool_spelling(lines, field_masks(lines, ram_values, values, bits), values)
        for i, lit in hits:
            m = POOL.match(lines[i])
            lines[i] = m[1] + lit + m[4]
        done += len(hits)
        if hits and not dry_run:
            open(path, 'w').write('\n'.join(lines))
    tables = word_tables()
    for path in sorted(glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True)):
        lines = open(path).read().split('\n')
        hits = same_pool_spelling(lines, table_masks(lines, tables, bits), values)
        for i, lit in hits:
            m = POOL.match(lines[i])
            lines[i] = m[1] + lit + m[4]
        done += len(hits)
        if hits and not dry_run:
            open(path, 'w').write('\n'.join(lines))
    print(f'{done} bitfield masks named')
    return 0


def word_tables() -> dict:
    """{ROM table label: [struct, ...]} from the `/* table: <label> ...` comments of the struct
    headers: tables of packed words whose fields the code masks out (card_stats: CardStats)."""
    out = {}
    for h in sorted(glob.glob(os.path.join(paths.INCLUDE_DIR, 'structs', '*.h'))):
        text = open(h).read()
        for t in re.findall(r'/\* table: (\w+)', text):
            out[t] = re.findall(r'^struct (\w+)\s*$', text, re.M)
    return out


def table_masks(lines: list, tables: dict, bits: dict) -> list:
    """[(line index, new literal)] for `ldr rM, =N` in a function that loads a word table
    (word_tables), N being one of its structs' field masks and the next use of rM (within 8
    lines) an `and` (a table is read only, so no complement for a write)."""
    used = {t for t in tables if any(re.search(rf'=\s*{t}\s*$', l.split('@')[0]) for l in lines)}
    cands = [c for t in used for st in tables[t] for c in bits.get(st, {}).get(0, ())]
    out = []
    for i, raw in enumerate(lines):
        m = re.match(r'\s*ldr\s+(\w+),\s*=\s*(0x[0-9A-Fa-f]+|\d+)\s*(?:@.*)?$', raw)
        if not m or not cands:
            continue
        v = int(m[2], 0)
        name = next((f'{n}_MASK' for _, _, mask, n in cands if v == mask), None)
        use = next((l for l in lines[i + 1:i + 9] if re.search(rf'\b{m[1]}\b', l.split('@')[0])), '')
        if name and re.match(rf'\s*ands?\s+\w+,\s*(?:\w+,\s*)?{m[1]}\b', use):
            out.append((i, name))
    return out


def same_pool_spelling(lines: list, hits: list, values: dict) -> list:
    """The hits whose value every `ldr =` of that value in the same pool (up to the next
    `.ltorg`/`.pool`) spells alike after the rewrite: GAS shares a pool entry only between
    identical expressions, so two spellings of one value would add a word."""
    new = dict(hits)
    spell, pool, seg = {}, [], 0
    for i, raw in enumerate(lines):
        s = raw.split('@')[0].strip()
        if s in ('.ltorg', '.pool'):
            seg += 1
            continue
        m = re.match(r'ldr\s+\w+,\s*=\s*(.+?)\s*$', s)
        if not m:
            continue
        text = new.get(i, m[1])
        if i in new:
            v = int(POOL.match(raw)[3], 0)
        else:
            try:
                v = int(text, 0)
            except ValueError:
                v = values.get(text)
        if v is not None:
            spell.setdefault((seg, v), set()).add(text)
            pool.append((i, seg, v))
    keep = {i for i, seg, v in pool if i in new and len(spell[(seg, v)]) == 1}
    return [(i, lit) for i, lit in hits if i in keep]


def fields(dry_run: bool) -> int:
    """Literal offsets added to a RAM block's address -> RAM names / struct field names."""
    from gxda import structs
    import ram_inventory
    cv = ram_inventory.consts()
    ram_values = {n: v for n, v in cv.items() if _is_ram(v)}
    ram_names = {}
    for n, v in sorted(ram_values.items()):     # a real name beats an UnkRam_ placeholder
        if v not in ram_names or ram_names[v].startswith('UnkRam_') and not n.startswith('UnkRam_'):
            ram_names[v] = n
    offsets = structs.offsets()
    structs.write()
    values = dict(cv)
    values.update({f'{s}_SIZE': d['size'] for s, d in structs.layout().items()})
    for names in offsets.values():
        values.update({n: off for off, n in names.items()})
    # blocks declared as arrays (`extern struct T Block[k];`): offsets into element 1.. too
    strides = {}
    for h in glob.glob(os.path.join(paths.INCLUDE_DIR, 'structs', '*.h')):
        for t, blk, k in re.findall(r'^extern struct (\w+) (\w+)\[(\d+)\];', open(h).read(), re.M):
            size = structs.layout().get(t, {}).get('size')
            name = next((n for n, v in sorted(cv.items()) if n.endswith('_SIZE') and v == size), None)
            if name:
                strides[blk] = (name, size, int(k))
    done = 0
    for path in sorted(glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True)):
        orig = open(path).read().split('\n')
        # placeholder spellings (`UnkRam_X - Block`) are looked at again: a field may name them now
        lines = [re.sub(r'=\s*(UnkRam_\w+) - (\w+)(?=\s*(?:@|$))',
                        lambda m: f'={cv[m[1]] - cv[m[2]]:#x}' if m[1] in cv and m[2] in cv else m[0], l) for l in orig]
        hits = same_pool_spelling(lines, field_offsets(lines, ram_names, ram_values, offsets, strides), values)
        hits = [(i, lit) for i, lit in hits if POOL.match(orig[i]) or not orig[i].split('=', 1)[1].strip().startswith(lit)]
        lines = list(orig)
        for i, lit in hits:
            m = POOL.match(re.sub(r'=\s*(UnkRam_\w+) - (\w+)(?=\s*(?:@|$))',
                                  lambda m: f'={cv[m[1]] - cv[m[2]]:#x}', orig[i]))
            lines[i] = m[1] + lit + m[4]
        hits = [h for h in hits if lines[h[0]] != orig[h[0]]]
        done += len(hits)
        if hits and not dry_run:
            open(path, 'w').write('\n'.join(lines))
    print(f'{done} block offsets named')
    return 0


def files() -> list:
    return (sorted(glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True))
            + sorted(glob.glob(os.path.join(paths.ASM_DIR, 'data', '**', '*.S'), recursive=True)))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--dry-run', action='store_true')
    ap.add_argument('--max-offset', type=lambda s: int(s, 0), default=0x10000)
    ap.add_argument('--label-strings', action='store_true')
    ap.add_argument('--hardware', action='store_true')
    ap.add_argument('--ram', action='store_true')
    ap.add_argument('--placeholders', action='store_true')
    ap.add_argument('--cards', action='store_true')
    ap.add_argument('--fields', action='store_true')
    ap.add_argument('--masks', action='store_true')
    args = ap.parse_args()
    if args.fields:
        return fields(args.dry_run)
    if args.masks:
        return masks(args.dry_run)
    if args.hardware:
        return hardware(args.dry_run)
    if args.ram:
        return ram(args.dry_run)
    if args.placeholders:
        return placeholders(args.dry_run)
    if args.cards:
        return cards(args.dry_run)
    addrs, names = symbols()
    if args.label_strings:
        targets = set()
        for path in files():
            if os.path.exists(path):
                text = open(path).read()
                targets |= {int(m[2], 16) for m in LITERAL.finditer(text)}
                for line in text.split('\n'):
                    m = WORD_LINE.match(line)
                    if m:
                        targets |= {int(x.strip(), 16) for x in m[2].partition('@')[0].split(',')
                                    if RAW.match(x.strip())}
        targets -= set(addrs)
        print(f'labelled {label_strings(targets)} strings')
        subprocess.run(['make', 'reassemble'], cwd=paths.ROOT, capture_output=True, check=True)
        addrs, names = symbols()
    done, left = 0, {}

    def sub(v_text: str) -> str:
        nonlocal done
        r = resolve(int(v_text, 16), addrs, names, args.max_offset)
        if r is None:
            left[v_text] = left.get(v_text, 0) + 1
            return v_text
        done += 1
        return r

    for path in files():
        if not os.path.exists(path):
            continue
        text = open(path).read()
        new = LITERAL.sub(lambda m: m[1] + sub(m[2]), text)
        lines = []
        for line in new.split('\n'):
            m = WORD_LINE.match(line)
            if m and not line.lstrip().startswith('@'):
                body, _, comment = m[2].partition('@')
                items = [x.strip() for x in body.split(',')]
                if any(RAW.match(x) for x in items):
                    items = [sub(x) if RAW.match(x) else x for x in items]
                    line = m[1] + ', '.join(items) + (('   @' + comment) if comment else '')
            lines.append(line)
        new = '\n'.join(lines)
        if new != text and not args.dry_run:
            with open(path, 'w') as f:
                f.write(new)
    print(f'{done} literals named; {sum(left.values())} left raw ({len(left)} values)')
    for v, n in sorted(left.items(), key=lambda kv: -kv[1])[:30]:
        print(f'  {v}: {n}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

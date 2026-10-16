#!/usr/bin/env python3
"""ROM coverage report.

Walks the .include graph rooted at src/asm/main.S and classifies every ROM
byte as either emitted verbatim by an ``.incbin`` slice of original.gba
(undecoded) or produced by hand-written/generated assembly and derived asset
bins (decoded).  Prints the overall decoded percentage plus a ranked list of
the largest contiguous undecoded regions -- the work queue for future
reconstruction.

Usage: python3 tools/coverage.py [--all] [--top N] [--json PATH]
"""

import argparse
import ast
import glob
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

ROOT_MAIN = os.path.join(paths.ASM_DIR, 'main.S')
SEARCH_PATHS = (paths.ASM_DIR, paths.GENERATED_DIR, paths.SRC_DIR)

INCBIN_RE = re.compile(r'\.incbin\s+"([^"]+)"\s*(.*)$')
INCLUDE_RE = re.compile(r'\.include\s+"([^"]+)"')


def strip_comments(line):
    """Drop GAS '@' comments, respecting double-quoted strings."""
    out = []
    in_str = False
    for ch in line:
        if ch == '"':
            in_str = not in_str
        elif ch == '@' and not in_str:
            break
        out.append(ch)
    return ''.join(out)


def eval_expr(expr):
    """Evaluate a size/offset expression of integers and + - * << >> |."""
    expr = expr.strip().strip(',').strip()
    if not expr:
        return None

    def _ev(node):
        if isinstance(node, ast.Constant) and isinstance(node.value, int):
            return node.value
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
            return -_ev(node.operand)
        if isinstance(node, ast.BinOp):
            l, r = _ev(node.left), _ev(node.right)
            op = type(node.op)
            if op is ast.Add:
                return l + r
            if op is ast.Sub:
                return l - r
            if op is ast.Mult:
                return l * r
            if op is ast.LShift:
                return l << r
            if op is ast.RShift:
                return l >> r
            if op is ast.BitOr:
                return l | r
        raise ValueError(f'unsupported expression: {expr!r}')

    return _ev(ast.parse(expr, mode='eval').body)


def find_include(name, from_dir):
    for base in (from_dir,) + SEARCH_PATHS:
        cand = os.path.normpath(os.path.join(base, name))
        if os.path.isfile(cand):
            return cand
    return None


def scan_file(path, rom_size, intervals, stats, seen):
    """Collect undecoded intervals and per-file stats recursively."""
    path = os.path.normpath(path)
    real = os.path.realpath(path)
    if real in seen:
        return
    seen.add(real)
    stats.setdefault('per_file', {})
    undec = dec = 0
    with open(path, encoding='utf-8', errors='replace') as fh:
        for line in fh:
            line = strip_comments(line)
            m = INCBIN_RE.search(line)
            if m:
                fname, rest = m.group(1), m.group(2)
                if fname == 'original.gba':
                    args = [a.strip() for a in rest.split(',') if a.strip()]
                    off = eval_expr(args[0])
                    assert off is not None, line
                    if len(args) > 1:
                        size = eval_expr(args[1])
                        assert size is not None, line
                    else:
                        size = rom_size - off
                    intervals.append((off, off + size))
                    undec += size
                    continue
                bin_path = os.path.normpath(
                    os.path.join(os.path.dirname(path), fname))
                dec += os.path.getsize(bin_path) if os.path.isfile(bin_path) else 0
                continue
            m = INCLUDE_RE.search(line)
            if m:
                inc = find_include(m.group(1), os.path.dirname(path))
                if inc:
                    scan_file(inc, rom_size, intervals, stats, seen)
                continue
            if re.search(r'\.(byte|asciz|ascii|short|hword|word|long|sjis)'
                         r'\b|\.(irp|rept)\b', line):
                dec += 4  # rough credit; exact size irrelevant to totals
    entry = stats['per_file'].setdefault(
        os.path.relpath(path, paths.ROOT), {'undecoded': 0})
    entry['undecoded'] += undec


def merge_intervals(intervals):
    merged = []
    for start, end in sorted(intervals):
        if merged and start <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1], end)
        else:
            merged.append([start, end])
    return merged


def coverage(rom_path=paths.ROM_PATH, main_asm=ROOT_MAIN):
    rom_size = os.path.getsize(rom_path)
    intervals = []
    stats = {}
    scan_file(main_asm, rom_size, intervals, stats, set())
    gaps = [(e - s, s, e) for s, e in merge_intervals(intervals)]
    undec = sum(g[0] for g in gaps)
    return {
        'rom_size': rom_size,
        'undecoded': undec,
        'decoded': rom_size - undec,
        'percent_decoded': (rom_size - undec) / rom_size * 100,
        'regions': sorted(gaps, reverse=True),
        'stats': stats,
    }


LITERAL = re.compile(r'(?:\bldr\s+\w+,\s*=|^\s*\.word\s+)([^@\n]+)', re.M)
NUMBER = re.compile(r'^(?:0x[0-9A-Fa-f]+|\d+)$')
ADDRESS = re.compile(r'^0x0?(?:20[0-3][0-9A-Fa-f]{4}|300[0-7][0-9A-Fa-f]{3}|[89][0-9A-Fa-f]{6})$')   # EWRAM, IWRAM, ROM


def literal_stats(func_dir=os.path.join(paths.ASM_DIR, 'func')):
    """Pool literals (`ldr rX, =...`) and `.word` entries in function
    sources: how many are symbolic (label/constant) vs raw numbers."""
    total = named = addr_total = addr_named = 0
    for name in os.listdir(func_dir):
        if not name.endswith('.S'):
            continue
        with open(os.path.join(func_dir, name)) as fh:
            for m in LITERAL.finditer(fh.read()):
                for item in m.group(1).split(','):
                    item = item.strip()
                    raw = bool(NUMBER.match(item))
                    total += 1
                    named += not raw
                    if raw and ADDRESS.match(item):
                        addr_total += 1
                    elif not raw and not item.startswith('.L'):
                        addr_total += 1
                        addr_named += 1
    return {'literals': total, 'named': named,
            'address_literals': addr_total, 'address_named': addr_named}


README_START, README_END = '<!-- coverage:start -->', '<!-- coverage:end -->'


RAW_DATA_LINE = re.compile(r'^\s*\.(byte|hword|short|word)\s+(.*)')
RAW_NUMBER = re.compile(r'^(0x[0-9A-Fa-f]+|-?\d+)$')
DATA_SIZES = {'byte': 1, 'hword': 2, 'short': 2, 'word': 4}


def raw_data_stats(main_asm=ROOT_MAIN) -> dict:
    """Bytes the hand-written data sources (main.S, src/asm/data) spell out as
    plain numbers in .byte/.hword/.word lines: built from source but not yet
    decoded into a format (labels/expressions do not count).  Per label."""
    files = [main_asm] + sorted(glob.glob(os.path.join(paths.ASM_DIR, 'data', '**', '*.S'), recursive=True))
    per, label = {}, None
    for path in files:
        label = os.path.relpath(path, paths.ASM_DIR)
        for line in open(path):
            m = re.match(r'^(\w+):', line)
            if m:
                label = m.group(1)
                continue
            m = RAW_DATA_LINE.match(line)
            if m:
                items = [x.strip() for x in strip_comments(m.group(2)).split(',') if x.strip()]
                n = sum(DATA_SIZES[m.group(1)] for x in items if RAW_NUMBER.match(x))
                if n:
                    per[label] = per.get(label, 0) + n
    return {'bytes': sum(per.values()), 'largest': sorted(per.items(), key=lambda kv: -kv[1])[:10]}


FUNC_INCLUDE = re.compile(r'^\s*\.include\s+"(func/\w+\.S|c/[\w/]+\.s)"', re.M)
ELF = os.path.join(paths.ROOT, 'tmp', 'rebuilt.elf')


def code_stats(main_asm=ROOT_MAIN, elf=ELF):
    """Functions (and bytes) built from C (src/c, included as c/*.s) vs still
    assembly (func/*.S), in main.S order.  Assembly files marked `@ stays asm:`
    (libgcc, BIOS wrappers) and ARM-mode files are counted apart: they are not
    C-shaped.  Sizes come from the start addresses in tmp/rebuilt.elf (None
    when it is missing)."""
    if not os.path.exists(elf):
        return None
    import subprocess
    syms = {}
    for line in subprocess.run(['arm-none-eabi-nm', elf], capture_output=True, text=True).stdout.splitlines():
        v, _, name = line.split()
        syms[name] = int(v, 16)
    text = open(main_asm).read()
    entries = []   # (address, kind, name)
    for m in FUNC_INCLUDE.finditer(text):
        inc = m.group(1)
        before = text[:m.start()].rstrip().rsplit('\n', 1)[-1].strip()
        if inc.startswith('c/'):
            src = os.path.join(paths.SRC_DIR, 'c', inc[2:-2] + '.c')
            body = open(src).read()
            name = re.search(r'^\w[\w\s\*]*?\b(\w+)\s*\([^;]*\)\s*\{', body, re.M).group(1)
            kind = 'c'
        else:
            body = open(os.path.join(paths.ASM_DIR, inc)).read()
            lab = re.search(r'^([A-Za-z_]\w*):', body, re.M)
            name = before[:-1] if before.endswith(':') else (lab.group(1) if lab else None)
            kind = ('arm' if re.search(r'^\s*\.arm\b', body, re.M)
                    else 'lib' if '@ stays asm:' in body else 'asm')
        if name in syms:
            entries.append((syms[name], kind, name))
    entries.sort()
    out = {k: [0, 0] for k in ('c', 'asm', 'lib', 'arm')}
    largest = []
    for i, (addr, kind, name) in enumerate(entries):
        nxt = entries[i + 1][0] if i + 1 < len(entries) else min(
            (v for v in syms.values() if v > addr), default=addr)
        out[kind][0] += 1
        out[kind][1] += nxt - addr
        if kind == 'asm':
            largest.append((nxt - addr, name))
    return {'kinds': out, 'largest_asm': sorted(largest, reverse=True)[:5]}


def report(rep: dict, lit: dict, limit: int) -> str:
    rom = rep['rom_size']
    out = [f'ROM size : {rom} bytes ({rom / 1048576:.2f} MiB)',
           f'Decoded  : {rep["decoded"]} bytes ({rep["percent_decoded"]:.3f}% of ROM)',
           f'Incbin\'d : {rep["undecoded"]} bytes ({100 - rep["percent_decoded"]:.3f}% of ROM) across '
           f'{len(rep["regions"])} contiguous region(s)',
           f'Raw data : {rep["raw_data"]["bytes"]} bytes of the decoded part are plain numbers in '
           f'.byte/.hword/.word lines (format not decoded yet; largest: '
           + ', '.join(f'{k} {v}' for k, v in rep['raw_data']['largest'][:5]) + ')',
           f'Literals : {lit["named"]}/{lit["literals"]} named '
           f'({lit["named"] / max(1, lit["literals"]) * 100:.3f}%) in function pools/tables',
           f'  address-like: {lit["address_named"]}/{lit["address_literals"]} named '
           f'({lit["address_named"] / max(1, lit["address_literals"]) * 100:.3f}%)']
    code = rep.get('code')
    if code:
        k = code['kinds']
        fn = k['c'][0] + k['asm'][0]
        by = k['c'][1] + k['asm'][1]
        out += [f'Code in C: {k["c"][0]}/{fn} functions ({k["c"][0] / max(1, fn) * 100:.3f}%), '
                f'{k["c"][1]}/{by} bytes ({k["c"][1] / max(1, by) * 100:.3f}%) of the Thumb code',
                f'  stays asm: {k["lib"][0]} library functions ({k["lib"][1]} bytes), '
                f'{k["arm"][0]} ARM-mode ({k["arm"][1]} bytes); largest asm: '
                + ', '.join(f'{n} {b}' for b, n in code['largest_asm'])]
    if limit:
        out += ['', f'Undecoded regions ({"all" if limit == len(rep["regions"]) else f"top {limit}"}, '
                'largest first):',
                f'  {"bus range":<27} {"file range":<27} {"size":>12} {"%rom":>8}']
        for size, s, e in rep['regions'][:limit]:
            bus_s, bus_e = s + paths.ROM_BASE, e + paths.ROM_BASE
            out.append(f'  0x{bus_s:08X}-0x{bus_e:08X} 0x{s:08X}-0x{e:08X} '
                       f'{size:>10} B {size / rom * 100:>7.2f}%')
    return '\n'.join(out) + '\n'


def update_readme(path: str, text: str) -> None:
    """Replace the fenced block between the coverage markers of `path`."""
    doc = open(path).read()
    a, b = doc.index(README_START) + len(README_START), doc.index(README_END)
    new = doc[:a] + '\n```text\n' + text + '```\n' + doc[b:]
    if new != doc:
        with open(path, 'w') as f:
            f.write(new)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--all', action='store_true',
                    help='list every undecoded region, not just the top ones')
    ap.add_argument('--top', type=int, default=20)
    ap.add_argument('--json', metavar='PATH', help='also write JSON report')
    ap.add_argument('--readme', metavar='PATH',
                    help='also rewrite the block between the coverage markers of PATH '
                         '(README.md; run by the tools/hooks/pre-commit hook)')
    args = ap.parse_args(argv)

    rep = coverage()
    rep['raw_data'] = raw_data_stats()
    lit = literal_stats()
    rep['literal_stats'] = lit
    rep['code'] = code_stats()
    limit = len(rep['regions']) if args.all else min(args.top, len(rep['regions']))
    text = report(rep, lit, limit)
    print(text, end='')
    if args.readme:
        update_readme(args.readme, report(rep, lit, min(10, len(rep['regions']))))
    if args.json:
        with open(args.json, 'w') as fh:
            json.dump({**rep, 'regions': [[size, s, e]
                                          for size, s, e in rep['regions']]},
                      fh, indent=1)
        print(f'\nJSON report written to {args.json}')


if __name__ == '__main__':
    main()

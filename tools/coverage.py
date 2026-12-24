#!/usr/bin/env python3
"""ROM coverage report.

Walks the .include graph of every object src/linker.ld lists and classifies every ROM
byte as either emitted verbatim by an ``.incbin`` slice of original.gba
(undecoded) or produced by hand-written/generated assembly and derived asset
bins (decoded).  Also counts the code in C and the named literals, functions,
RAM addresses, struct fields, arguments and locals.  Prints one row per
metric; a finished metric has no row (it comes back when it regresses), and
undecoded regions are listed largest first.

Usage: python3 tools/coverage.py [--all] [--top N] [--json PATH]
"""

import argparse
import ast
import bisect
import functools
import glob
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

SEARCH_PATHS = (paths.ASM_DIR, paths.GENERATED_DIR, paths.SRC_DIR)

INCBIN_RE = re.compile(r'\.incbin\s+"([^"]+)"\s*(.*)$')
INCLUDE_RE = re.compile(r'\.include\s+"([^"]+)"')


@functools.lru_cache(maxsize=None)
def read(path: str) -> str:
    with open(path, encoding='utf-8', errors='replace') as fh:
        return fh.read()


@functools.lru_cache(maxsize=None)
def c_sources() -> list:
    return glob.glob(os.path.join(paths.SRC_DIR, 'c', '**', '*.c'), recursive=True)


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


def scan_file(path, rom_size, intervals, seen):
    """Collect the original.gba .incbin intervals of a source and its includes."""
    path = os.path.normpath(path)
    if path in seen:
        return
    seen.add(path)
    text = read(path)
    if '.incbin' not in text and '.include' not in text:
        return
    for line in text.splitlines():
        if '.incbin' not in line and '.include' not in line:
            continue
        line = strip_comments(line)
        m = INCBIN_RE.search(line)
        if m:
            if m.group(1) in ('original.gba', 'roms/us.gba'):
                args = [a.strip() for a in m.group(2).split(',') if a.strip()]
                off = eval_expr(args[0])
                assert off is not None, line
                size = eval_expr(args[1]) if len(args) > 1 else rom_size - off
                assert size is not None, line
                intervals.append((off, off + size))
            continue
        m = INCLUDE_RE.search(line)
        if m:
            inc = find_include(m.group(1), os.path.dirname(path))
            if inc:
                scan_file(inc, rom_size, intervals, seen)


def merge_intervals(intervals):
    merged = []
    for start, end in sorted(intervals):
        if merged and start <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1], end)
        else:
            merged.append([start, end])
    return merged


def coverage(objects, rom_path=paths.ROM_PATH):
    rom_size = os.path.getsize(rom_path)
    intervals = []
    seen = set()
    for _, src in objects:
        if src:
            scan_file(src, rom_size, intervals, seen)
    gaps = [(e - s, s, e) for s, e in merge_intervals(intervals)]
    undec = sum(g[0] for g in gaps)
    return {
        'rom_size': rom_size,
        'undecoded': undec,
        'decoded': rom_size - undec,
        'percent_decoded': (rom_size - undec) / rom_size * 100,
        'regions': sorted(gaps, reverse=True),
    }


LITERAL = re.compile(r'(?:\bldr\s+\w+,\s*=|^\s*\.word\s+)([^@\n]+)', re.M)
NUMBER = re.compile(r'^(?:0x[0-9A-Fa-f]+|\d+)$')
PLACEHOLDER = re.compile(r'\bUnkRam_[0-9A-F]{8}\b|\b\w+_unk_[0-9A-Fa-f]')   # names still to be reviewed
ADDRESS = re.compile(r'^0x0?(?:20[0-3][0-9A-Fa-f]{4}|300[0-7][0-9A-Fa-f]{3}|[89][0-9A-Fa-f]{6})$')   # EWRAM, IWRAM, ROM


def literal_stats(func_dir=paths.FUNC_DIR):
    """Pool literals (`ldr rX, =...`) and `.word` entries in function
    sources: how many are symbolic (label/constant) vs raw numbers."""
    total = named = placeholder = addr_total = addr_named = 0
    for name in glob.glob(os.path.join(func_dir, '**', '*.S'), recursive=True):
        for m in LITERAL.finditer(read(name)):
            for item in m.group(1).split(','):
                item = item.strip()
                raw = bool(NUMBER.match(item))
                total += 1
                named += not raw
                placeholder += not raw and bool(PLACEHOLDER.search(item))
                if raw and ADDRESS.match(item):
                    addr_total += 1
                elif not raw and not item.startswith('.L'):
                    addr_total += 1
                    addr_named += 1
    return {'literals': total, 'named': named, 'placeholder': placeholder,
            'address_literals': addr_total, 'address_named': addr_named}


README_START, README_END = '<!-- coverage:start -->', '<!-- coverage:end -->'


RAW_DATA_LINE = re.compile(r'^\s*\.(byte|hword|short|word)\s+(.*)')
RAW_NUMBER = re.compile(r'^(0x[0-9A-Fa-f]+|-?\d+)$')
DATA_SIZES = {'byte': 1, 'hword': 2, 'short': 2, 'word': 4}


def raw_data_stats() -> dict:
    """Bytes the hand-written data sources (src/asm/data) spell out as
    plain numbers in .byte/.hword/.word lines: built from source but not yet
    decoded into a format (labels/expressions do not count).  Per label."""
    files = sorted(glob.glob(os.path.join(paths.ASM_DIR, 'data', '**', '*.S'), recursive=True))
    per, label = {}, None
    for path in files:
        label = os.path.relpath(path, paths.ASM_DIR)
        for line in read(path).splitlines():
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


ELF = os.path.join(paths.ROOT, 'tmp', 'rebuilt.elf')
C_FUNC_NAME = re.compile(r'^\w[\w\s\*]*?\b(\w+)\s*\([^;]*\)\s*\{', re.M)
C_DEFINE = re.compile(r'^[ \t]*#[ \t]*define[ \t]+(\w+)', re.M)
C_MARK = '@@coverage@@'
CONST_DATA = re.compile(r'^const\b[^;{]*=', re.M)


def c_func_name(text: str):
    """Name of the first function a C text defines, without the static (inline) helpers."""
    return next((m.group(1) for m in C_FUNC_NAME.finditer(text) if 'static' not in m.group(0)), None)


def preprocess(text: str) -> subprocess.CompletedProcess:
    return subprocess.run(['arm-none-eabi-gcc', '-E', '-P', '-x', 'c', *paths.c_include_args(), '-'],
                          input=text, capture_output=True, text=True)


def template_func_names(srcs: list) -> dict:
    """{source: function name} of the C sources whose function comes from a template macro or
    generated include (src/include/game, tmp/generated/include): the name after preprocessing.
    All go through one gcc run, each followed by #undefs of its own macros; if that fails, one
    run per source."""
    pre = preprocess(''.join(f'{C_MARK}\n{read(s)}\n' + ''.join(f'#undef {d}\n' for d in C_DEFINE.findall(read(s)))
                             for s in srcs))
    parts = (pre.stdout.split(C_MARK)[1:] if pre.returncode == 0
             else [preprocess(read(s)).stdout for s in srcs])
    # a macro that declares before it defines puts both on one line
    return {s: c_func_name(re.sub(r';[ \t]*', ';\n', t)) for s, t in zip(srcs, parts, strict=True)}


def code_stats(objects, elf=ELF):
    """Functions (and bytes) built from C (src/c, objects c/*) vs still
    assembly (func/*.S), in linker-script order.  Assembly files marked `@ stays asm:`
    (BIOS wrappers), agbcc's libraries (lib/*) and ARM-mode files are counted apart:
    they are not C-shaped.  Sizes come from the start addresses in tmp/rebuilt.elf (None
    when it is missing)."""
    if not os.path.exists(elf):
        return None
    syms = {}
    functions = []     # (address, name) of the compiled ones: only the compiler writes their size
    for line in subprocess.run(['arm-none-eabi-readelf', '-sW', elf], capture_output=True, text=True).stdout.splitlines():
        f = line.split()
        if len(f) != 8 or not f[0][:-1].isdigit() or f[6] == 'UND' or f[7].startswith('$'):
            continue
        syms[f[7]] = int(f[1], 16) & (~1 if f[3] == 'FUNC' else ~0)
        if f[3] == 'FUNC' and f[2] != '0':
            functions.append((syms[f[7]], f[7]))
    found = []     # (kind, function name, or the C source when a template defines it)
    templates = []
    for inc, path in objects:
        if inc.startswith('c/'):
            rel = inc[2:-2] + '.c'
            src = os.path.join(paths.SRC_DIR, 'c', rel)
            if not os.path.exists(src):
                src = paths.generated(os.path.join('c_src', rel))
                # generated data (tens of MB) defines no function: do not search or preprocess it
                if not os.path.exists(src) or CONST_DATA.search(read(src)):
                    continue
            name = c_func_name(read(src))
            if not name:
                templates.append(src)
            found.append(('c', name or src))
        elif inc.startswith('func/'):
            body = read(path)
            lab = re.search(r'^([A-Za-z_]\w*):', body, re.M)
            kind = ('arm' if '.arm' in body and re.search(r'^\s*\.arm\b', body, re.M)
                    else 'lib' if '@ stays asm:' in body else 'asm')
            found.append((kind, lab.group(1) if lab else None))
        elif inc.startswith('lib/'):   # members of agbcc's libraries
            obj = os.path.join(paths.ROOT, 'tmp', 'obj', inc[:-2] + '.o')
            nm = subprocess.run(['arm-none-eabi-nm', '-g', '--defined-only', obj],
                                capture_output=True, text=True, check=True)
            found += [('lib', line.split()[2]) for line in nm.stdout.splitlines()]
    names = template_func_names(templates)
    entries = []   # (address, kind, name)
    missing = []   # sources whose function the ELF does not have: it predates a rename or a new file
    for kind, name in found:
        name = names.get(name, name)   # None: const data in C (src/c/data), no function
        if name in syms:
            entries.append((syms[name], kind, name))
        elif name:
            missing.append(name)
    entries.sort()
    # a C source can define several functions: those the ELF has up to the next source
    functions.sort()
    entries = [e for i, first in enumerate(entries) for e in (
        [first] if first[1] != 'c' else [first] + [
            (a, 'c', n) for a, n in functions[bisect.bisect_right(functions, (first[0], '~')):
                                              bisect.bisect_left(functions, (entries[i + 1][0], '') if i + 1 < len(entries) else (first[0], '~'))]])]
    out = {k: [0, 0] for k in ('c', 'asm', 'lib', 'arm')}
    largest = []
    for i, (addr, kind, name) in enumerate(entries):
        nxt = entries[i + 1][0] if i + 1 < len(entries) else min(
            (v for v in syms.values() if v > addr), default=addr)
        out[kind][0] += 1
        out[kind][1] += nxt - addr
        if kind == 'asm':
            largest.append((nxt - addr, name))
    named = sum(not ANON_FUNC.match(n) for _, _, n in entries)
    return {'kinds': out, 'largest_asm': sorted(largest, reverse=True)[:5], 'names': [named, len(entries)],
            'missing': missing}


ANON_FUNC = re.compile(r'_?F_[0-9A-Fa-f]{8}$')
RAM_EQU = re.compile(r'^\s*\.equ\s+(\w+)\s*,\s*(0x0?[23][0-9A-Fa-f]{6})\b', re.M)
STRUCT_FIELD = re.compile(r'^\s+(?:struct\s+)?\w+\s+\**(\w+)\s*(?:\[[^]]*\])?\s*(?::\s*\d+)?\s*;', re.M)

# a function definition in src/c: return type and name at the start of a line, the
# parameter list, then the opening brace (same line or the next)
C_FUNC_DEF = re.compile(r'^[A-Za-z_][\w \t*]*?\b\w+\s*\(([^;{}]*?)\)\s*\{', re.M)
PLACEHOLDER_ARG = re.compile(r'(?:a|arg|param_)\d+$')


def c_params(text: str) -> list:
    """Parameter names of the function definitions in a C source."""
    out = []
    for m in C_FUNC_DEF.finditer(text):
        for p in m.group(1).split(','):
            p = p.strip()
            if p in ('', 'void', '...'):
                continue
            fp = re.search(r'\(\s*\*\s*(\w+)\s*\)', p)       # function pointer: void (*cb)(int)
            name = fp.group(1) if fp else re.search(r'(\w+)\s*(?:\[[^]]*\])*$', p)
            if name and not fp:
                name = name.group(1)
            if name:
                out.append(name)
    return out


# an address-valued integer constant in C: hex, or a shift (`224 << 20`) of one
C_ADDRESS = re.compile(r'(?<![\w.])(?:0x0?([2-9A-Ea-e][0-9A-Fa-f]{6})|(\d+) << (\d+)|(\d{8,9}))(?![\w.])')


# EWRAM, IWRAM, I/O, palette, VRAM, OAM, ROM, SRAM
MEMORY_RANGES = [(0x02000000, 0x02040000), (0x03000000, 0x03008000), (0x04000000, 0x04000400),
                 (0x05000000, 0x05000400), (0x06000000, 0x06018000), (0x07000000, 0x07000400),
                 (0x08000000, 0x0A000000), (0x0E000000, 0x0E010000)]


def c_address_literals() -> tuple:
    """(raw address constants in src/c, files with any): numbers that should be a gba.h
    hardware name or a RAM/ROM symbol."""
    n = files = 0
    for c in c_sources():
        k = 0
        for m in C_ADDRESS.finditer(read(c)):
            v = int(m[1], 16) if m[1] else int(m[4]) if m[4] else int(m[2]) << int(m[3])
            if any(lo <= v < hi for lo, hi in MEMORY_RANGES):
                k += 1
        n += k
        files += bool(k)
    return n, files


# a local variable declaration inside a function body (indented), and the decompilers' and
# permuter's placeholder names for them
C_LOCAL = re.compile(r'^[ \t]+(?:register |const |volatile |unsigned |signed )*(?:struct \w+|u8|u16|u32|s8|s16|s32|vu8|vu16|vu32|'
                     r'int|char|short|long|void)[ \t]+\**(\w+)\s*(?:\[[^\]]*\])*\s*(?:=[^;]*)?;', re.M)
PLACEHOLDER_LOCAL = re.compile(r'(?:v|p|r|sp|spC|sp)\d+$|temp_\w+|var_\w+|new_var\d*$|spC$')


def c_locals(text: str) -> list:
    """Local variable names declared in the function bodies of a C source."""
    return [m[1] for m in C_LOCAL.finditer(text)]


def name_stats() -> dict:
    """Named vs placeholder: RAM addresses in const.inc (UnkRam_<ADDR> vs a real name), the
    fields of the src/include/structs headers (unk_<off> vs a real name) and the parameters of
    the src/c functions (a0/arg0/param_1 vs a real name), as [named, total]."""
    ram = RAM_EQU.findall(read(os.path.join(paths.ASM_DIR, 'const.inc')))
    fields = [f for h in glob.glob(os.path.join(paths.SRC_DIR, 'include', 'structs', '*.h'))
              for f in STRUCT_FIELD.findall(read(h))]
    args = [a for c in c_sources() for a in c_params(read(c))]
    locs = [v for c in c_sources() for v in c_locals(read(c))]
    return {'ram': [sum(not n.startswith('UnkRam_') for n, _ in ram), len(ram)],
            'fields': [sum(not f.startswith('unk_') for f in fields), len(fields)],
            'args': [sum(not PLACEHOLDER_ARG.match(a) for a in args), len(args)],
            'locals': [sum(not PLACEHOLDER_LOCAL.match(v) for v in locs), len(locs)]}


NAME_ROWS = (('functions', 'Function names', 'F_<ADDR>'), ('ram', 'RAM names', 'UnkRam_<ADDR>'),
             ('fields', 'Struct fields', 'unk_<off>'), ('args', 'C arguments', 'a<N>/arg<N>'),
             ('locals', 'C locals', 'v<N>/p<N>/temp_/var_'))


# how much each metric counts in the total (percent): the code in C most, then what the ROM's bytes
# are and what things are called, the names with the widest use first
WEIGHTS = {'bytes_in_c': 40, 'functions_in_c': 10, 'decoded': 10, 'not_raw': 5, 'literals': 10,
           'functions': 10, 'fields': 6, 'args': 4, 'ram': 3, 'locals': 2}


def total(rep: dict, lit: dict) -> float:
    """The weighted percentage of all metrics; finished ones count as 100, so finishing one never
    lowers it.  Not in it: the address literals (part of the literals) and the raw addresses in C
    (no total to compare with)."""
    k = rep['code']['kinds']
    rom = rep['rom_size']
    shares = {'bytes_in_c': (k['c'][1], k['c'][1] + k['asm'][1]), 'functions_in_c': (k['c'][0], k['c'][0] + k['asm'][0]),
              'decoded': (rep['decoded'], rom), 'not_raw': (rom - rep['raw_data']['bytes'], rom),
              'literals': (lit['named'], lit['literals']), **rep['names']}
    return 100 * sum(WEIGHTS[m] * (done / all_ if all_ else 1) for m, (done, all_) in shares.items()) \
        / sum(WEIGHTS[m] for m in shares)


def report(rep: dict, lit: dict, limit: int, largest: bool = True) -> str:
    """One row per unfinished metric, then the `limit` largest undecoded regions.  `largest`
    adds the rows listing the largest items left, which change with almost every commit."""
    rom = rep['rom_size']
    out = []

    def row(label, text):
        out.append(f'{label:<15}: {text}')

    def share(label, done, total, note=''):
        if done < total:
            row(label, f'{done}/{total} ({done / total * 100:.3f}%){note}')

    if rep['undecoded']:
        row('ROM size', f'{rom} bytes ({rom / 1048576:.2f} MiB)')
        share('Decoded bytes', rep['decoded'], rom)
        row("Incbin'd", f'{rep["undecoded"]} bytes in {len(rep["regions"])} contiguous region(s)')
    raw = rep['raw_data']
    if raw['bytes']:
        row('Raw data', f'{raw["bytes"]} decoded bytes are plain numbers in .byte/.hword/.word lines')
        if largest:
            row('  largest', ', '.join(f'{k} {v}' for k, v in raw['largest'][:5]))
    share('Literals', lit['named'], lit['literals'], ' named in function pools/tables')
    share('  addresses', lit['address_named'], lit['address_literals'], ' named')
    if lit['placeholder']:
        row('  placeholders', f'{lit["placeholder"]} of the named are UnkRam_/unk_ names awaiting review')
    code = rep['code']
    if code:
        k = code['kinds']
        share('Functions in C', k['c'][0], k['c'][0] + k['asm'][0])
        share('Bytes in C', k['c'][1], k['c'][1] + k['asm'][1], ' of the Thumb code')
        if largest and code['largest_asm']:
            row('  largest asm', ', '.join(f'{n} {b}' for b, n in code['largest_asm']))
        if code['missing']:
            row('WARNING', f'{len(code["missing"])} functions are not in tmp/rebuilt.elf (renamed or new '
                f'since the last build; run make): ' + ', '.join(code['missing'][:8]))
    else:
        row('Functions in C', 'unknown, no tmp/rebuilt.elf (run make)')
    n, files = rep['c_addresses']
    if n:
        row('C literals', f'{n} raw address constants in {files} src/c files (want a gba.h name or a symbol)')
    for key, label, rest in NAME_ROWS:
        if key in rep['names']:
            share(label, *rep['names'][key], f' named, rest {rest}')
    if code:
        row('Total', f'{total(rep, lit):.3f}% (weighted: WEIGHTS in tools/coverage.py)')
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

    objects = paths.rom_objects()
    rep = coverage(objects)
    rep['raw_data'] = raw_data_stats()
    lit = literal_stats()
    rep['literal_stats'] = lit
    rep['code'] = code_stats(objects)
    rep['names'] = name_stats()
    rep['c_addresses'] = c_address_literals()
    if rep['code']:
        rep['names']['functions'] = rep['code']['names']
    limit = len(rep['regions']) if args.all else min(args.top, len(rep['regions']))
    text = report(rep, lit, limit)
    print(text, end='')
    if args.readme:
        if rep['code'] and rep['code']['missing']:
            # the counts would be short by those functions: keep the README as it is
            print(f'coverage: tmp/rebuilt.elf is out of date; not updating {args.readme} (run make)', file=sys.stderr)
            return 1
        update_readme(args.readme, report(rep, lit, min(10, len(rep['regions'])), largest=False))
    if args.json:
        with open(args.json, 'w') as fh:
            json.dump({**rep, 'regions': [[size, s, e]
                                          for size, s, e in rep['regions']]},
                      fh, indent=1)
        print(f'\nJSON report written to {args.json}')


if __name__ == '__main__':
    sys.exit(main())

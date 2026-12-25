#!/usr/bin/env python3
"""Check that struct field names used by assembly sources have generated equates.

Every identifier <Struct>_<field> in src/asm/**/*.S whose <Struct> has a
tmp/generated/struct_offsets/<Struct>.inc must be defined as an .equ in those
generated headers (struct field offsets, bit shifts and masks).  Prints one
path:line:name per missing name and exits 1 if any are found.

Usage: python3 tools/check_struct_equates.py [--no-build] [path ...]
"""

import argparse
import glob
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths  # noqa: E402

IDENT = re.compile(r'\b([A-Z][A-Za-z0-9]*)_([a-z]\w*)')
EQU = re.compile(r'\.equ\s+(\w+)')


def strip_comments(source):
    """Blank out @ line comments, // comments and /* */ blocks, keeping newlines;
    string literals are kept opaque so identifiers in text are not matched."""
    out = []
    i = 0
    n = len(source)
    while i < n:
        c = source[i]
        if c == '"':
            out.append(c)
            i += 1
            while i < n:
                c = source[i]
                if c == '\\' and i + 1 < n:
                    out.append('  ')
                    i += 2
                elif c == '"':
                    out.append(c)
                    i += 1
                    break
                elif c == '\n':
                    out.append(c)
                    i += 1
                else:
                    out.append(' ')
                    i += 1
        elif c == '@' or source.startswith('//', i):
            while i < n and source[i] != '\n':
                i += 1
        elif source.startswith('/*', i):
            j = source.find('*/', i + 2)
            j = n if j < 0 else j + 2
            out.append(''.join('\n' if ch == '\n' else ' '
                               for ch in source[i:j]))
            i = j
        else:
            out.append(c)
            i += 1
    return ''.join(out)


def load_equates(include_dir):
    """(struct names, defined names) from tmp/generated/struct_offsets/*.inc."""
    structs = set()
    defined = set()
    for path in glob.glob(os.path.join(include_dir, '**', '*.inc'),
                          recursive=True):
        structs.add(os.path.basename(path)[:-4])
        with open(path) as f:
            defined.update(EQU.findall(f.read()))
    return structs, defined


def missing_equates(sources, structs, defined):
    """[(path, line_no, name)] for <Struct>_<field> uses without an equate."""
    found = []
    for path, text in sources.items():
        for lineno, line in enumerate(strip_comments(text).splitlines(), 1):
            for m in IDENT.finditer(line):
                name = m.group(0)
                if m.group(1) in structs and name not in defined:
                    found.append((path, lineno, name))
    return found


def asm_files(roots):
    files = []
    for root in roots:
        if os.path.isfile(root):
            files.append(root)
        else:
            for dirpath, _, names in os.walk(root):
                files.extend(os.path.join(dirpath, n)
                             for n in names if n.endswith('.S'))
    return sorted(files)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument('--no-build', action='store_true',
                    help='use existing struct_offsets headers without running make')
    ap.add_argument('paths', nargs='*',
                    help='assembly files/directories (default: src/asm)')
    args = ap.parse_args()

    include_dir = os.path.join(paths.GENERATED_DIR, 'struct_offsets')
    if not args.no_build:
        subprocess.run(['make', '-s', 'tmp/generated/struct_offsets.inc'],
                       cwd=paths.ROOT, capture_output=True, text=True)
    if not os.path.isdir(include_dir):
        print(f'error: {include_dir} not generated; run make '
              'tmp/generated/struct_offsets.inc', file=sys.stderr)
        return 2
    structs, defined = load_equates(include_dir)
    roots = args.paths or [paths.ASM_DIR]
    sources = {}
    for path in asm_files(roots):
        rel = os.path.relpath(path, paths.ROOT)
        with open(path) as f:
            sources[rel] = f.read()
    missing = missing_equates(sources, structs, defined)
    for path, lineno, name in missing:
        print(f'{path}:{lineno}:{name}')
    return 1 if missing else 0


if __name__ == '__main__':
    sys.exit(main())

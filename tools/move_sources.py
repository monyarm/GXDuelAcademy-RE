#!/usr/bin/env python3
"""Move function sources into a subfolder: the asm source (src/asm/func/<dir>/<stem>.S) and
the C source (src/c/<dir>/<stem>.c) of each function, whichever exists, with `git mv`, and
the object paths in src/ld.  A function placed by a SORT_BY_NAME run is split out of it
first (gxda.ldlayout.replace_object).

  python3 tools/move_sources.py DIR STEM...          (DIR relative to src/asm/func and src/c)
  python3 tools/move_sources.py --map FILE           (lines `dir: stem stem ...`)
"""

import argparse
import glob
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gxda import ldlayout, paths  # noqa: E402

C_DIR = os.path.join(paths.SRC_DIR, 'c')
LD_GLOB = os.path.join(paths.SRC_DIR, 'ld', '*.ld')


def c_sources() -> dict:
    """{stem: path relative to src/c without .c}."""
    out = {}
    for p in glob.glob(os.path.join(C_DIR, '**', '*.c'), recursive=True):
        out[os.path.splitext(os.path.basename(p))[0]] = os.path.splitext(os.path.relpath(p, C_DIR))[0]
    return out


def git_mv(src: str, dst: str):
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    subprocess.run(['git', 'mv', src, dst], check=True)
    os.utime(dst)  # newer than an object an earlier source of that name left


def rewrite_ld(old: str, new: str):
    """Object path tmp/obj/<old>.o -> tmp/obj/<new>.o (and the src/c path in C lines' comments)."""
    pat = re.compile(r'(?<![\w/])tmp/obj/' + re.escape(old) + r'\.o\b')
    src = None
    if old.startswith('c/'):
        src = re.compile(r'(?<![\w/])src/' + re.escape(old) + r'\.c\b')
    for f in glob.glob(LD_GLOB):
        t = open(f).read()
        u = pat.sub('tmp/obj/' + new + '.o', t)
        if src:
            u = src.sub('src/' + new + '.c', u)
        if u != t:
            open(f, 'w').write(u)


def move(stem: str, folder: str, funcs: dict, cs: dict) -> bool:
    moved = False
    if stem in funcs:
        old = funcs[stem]
        new = os.path.join(folder, stem)
        if old != new:
            # a function inside a SORT_BY_NAME run gets its own line first
            ldlayout.replace_object(f'func/{old}', [f'tmp/obj/func/{old}.o(.rom)'])
            git_mv(os.path.join(paths.FUNC_DIR, old + '.S'), os.path.join(paths.FUNC_DIR, new + '.S'))
            rewrite_ld(f'func/{old}', f'func/{new}')
            moved = True
    if stem in cs:
        old = cs[stem]
        new = os.path.join(folder, stem)
        if old != new:
            git_mv(os.path.join(C_DIR, old + '.c'), os.path.join(C_DIR, new + '.c'))
            rewrite_ld(f'c/{old}', f'c/{new}')
            moved = True
    if stem not in funcs and stem not in cs:
        print(f'{stem}: no source', file=sys.stderr)
    return moved


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--map', help='file of `dir: stem stem ...` lines')
    ap.add_argument('args', nargs='*')
    a = ap.parse_args()
    plan = []
    if a.map:
        for line in open(a.map):
            line = line.split('#')[0].strip()
            if line:
                folder, stems = line.split(':', 1)
                plan += [(folder.strip(), s) for s in stems.split()]
    elif len(a.args) >= 2:
        plan = [(a.args[0], s) for s in a.args[1:]]
    else:
        ap.error('give DIR STEM... or --map FILE')
    funcs, cs = paths.func_sources(), c_sources()
    n = sum(move(s, folder, funcs, cs) for folder, s in plan)
    print(f'{n} functions moved')
    return 0


if __name__ == '__main__':
    sys.exit(main())

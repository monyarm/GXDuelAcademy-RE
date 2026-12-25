#!/usr/bin/env python3
"""Rename functions (after review: AGENTS.md, names go through a batch review).

Each rename gives the function its new label (PascalCase) and file name (camelCase,
`src/asm/func/<dir>/<name>.S` and/or `src/c/<dir>/<name>.c`), optionally in a new
folder, and rewrites every mention: labels and calls in src/, the `.file` line, the
src/ld object lines (a function in a SORT_BY_NAME run is split out of it), the
research notes (docs/RE/, AGENTS.md) and the lift drafts in tmp/lift/best/.

  python3 tools/rename_symbol.py OLD NEW [DIR]
  python3 tools/rename_symbol.py --map FILE      (lines `OLD NEW [DIR]`, # comments)

OLD is a label (`F_080A2F80`, `DialogShowReserve`); DIR is relative to src/asm/func and
src/c (default: the function's current folder).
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
ANON = re.compile(r'F_[0-9A-F]{8}$')
TEXT_GLOBS = ['src/**/*.S', 'src/**/*.s', 'src/**/*.inc', 'src/**/*.c', 'src/**/*.h', 'src/**/*.ld',
              'src/**/*.jsonc', 'src/linker.ld', 'docs/RE/**/*.md', 'AGENTS.md', 'tmp/lift/best/*.c']


def camel(name: str) -> str:
    return name[0].lower() + name[1:]


def file_stem(label: str) -> str:
    """Source file stem of a function label: _F_<ADDR> for anonymous ones, else camelCase."""
    return '_' + label if ANON.match(label) else camel(label)


def c_sources() -> dict:
    return {os.path.splitext(os.path.basename(p))[0]: os.path.splitext(os.path.relpath(p, C_DIR))[0]
            for p in glob.glob(os.path.join(C_DIR, '**', '*.c'), recursive=True)}


def git_mv(src: str, dst: str):
    if src != dst:
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        subprocess.run(['git', 'mv', src, dst], check=True)
        os.utime(dst)  # newer than an object an earlier source of that name left


def ld_replace(old: str, new: str):
    pat = re.compile(r'(?<![\w/])' + re.escape(old) + r'\b')
    for f in glob.glob(ldlayout.LD_GLOB):
        t = open(f).read()
        u = pat.sub(new, t)
        if u != t:
            open(f, 'w').write(u)


def move(old: str, new: str, folder, funcs: dict, cs: dict) -> dict:
    """Move/rename the sources of OLD; returns {old word: new word} for the text pass."""
    words = {old: new}
    found = False
    asm_stem, c_stem = file_stem(old), old if ANON.match(old) else camel(old)
    if asm_stem in funcs:
        rel = funcs[asm_stem]
        d = os.path.dirname(rel) if folder is None else folder
        nrel = os.path.join(d, camel(new))
        ldlayout.replace_object(f'func/{rel}', [f'tmp/obj/func/{nrel}.o(.rom)'])
        git_mv(os.path.join(paths.FUNC_DIR, rel + '.S'), os.path.join(paths.FUNC_DIR, nrel + '.S'))
        words[f'.file "{asm_stem}.S"'] = f'.file "{camel(new)}.S"'
        if asm_stem != old:
            # the anonymous file stem _F_X also names the function in comments (`(_F_0809C854)`)
            words[asm_stem] = new if ANON.match(old) else camel(new)
        found = True
    if c_stem in cs:
        rel = cs[c_stem]
        d = os.path.dirname(rel) if folder is None else folder
        nrel = os.path.join(d, camel(new))
        git_mv(os.path.join(C_DIR, rel + '.c'), os.path.join(C_DIR, nrel + '.c'))
        ld_replace(f'tmp/obj/c/{rel}.o', f'tmp/obj/c/{nrel}.o')
        ld_replace(f'src/c/{rel}.c', f'src/c/{nrel}.c')
        if c_stem != old:
            words[c_stem] = camel(new)
        found = True
    if not found:
        print(f'{old}: no source', file=sys.stderr)
    best = os.path.join('tmp', 'lift', 'best', asm_stem + '.c')
    if os.path.exists(best):
        os.rename(best, os.path.join('tmp', 'lift', 'best', camel(new) + '.c'))
    return words


def rewrite_text(words: dict):
    files = {k: v for k, v in words.items() if k.startswith('.file')}
    plain = {k: v for k, v in words.items() if k not in files}
    pat = re.compile(r'(?<![\w.])(' + '|'.join(sorted(map(re.escape, plain), key=len, reverse=True)) + r')(?!\w)')
    n = 0
    for g in TEXT_GLOBS:
        for f in glob.glob(g, recursive=True):
            t = open(f, encoding='utf-8', errors='surrogateescape').read()
            u = t
            for k, v in files.items():
                u = u.replace(k, v)
            u = pat.sub(lambda m: plain[m[1]], u)
            if u != t:
                open(f, 'w', encoding='utf-8', errors='surrogateescape').write(u)
                n += 1
    return n


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--map')
    ap.add_argument('args', nargs='*')
    a = ap.parse_args()
    plan = []
    if a.map:
        for line in open(a.map):
            parts = line.split('#')[0].split()
            if parts:
                plan.append((parts[0], parts[1], parts[2] if len(parts) > 2 else None))
    elif len(a.args) in (2, 3):
        plan = [(a.args[0], a.args[1], a.args[2] if len(a.args) == 3 else None)]
    else:
        ap.error('give OLD NEW [DIR] or --map FILE')
    funcs, cs = paths.func_sources(), c_sources()
    words = {}
    for old, new, folder in plan:
        words.update(move(old, new, folder, funcs, cs))
        funcs, cs = paths.func_sources(), c_sources()
    print(f'{len(plan)} functions renamed, {rewrite_text(words)} files rewritten')
    return 0


if __name__ == '__main__':
    sys.exit(main())

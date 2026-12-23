#!/usr/bin/env python3
"""Turn the global labels inside a function source that no other file refers to into
local `.L_` labels (`F_080E22AE:` -> `.L_F_080E22AE:`, uses in the file renamed too).

The Ghidra import labelled every branch target it took for a function start; a label
only its own file uses is an ordinary branch target, and a second global label keeps
lift.py --apply from moving the function to C.  References are searched in every source
and generated file (src/, tmp/generated/, tools/), so names other code uses stay.

  python3 tools/demote_labels.py [--dry-run]
"""

import argparse
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gxda import paths  # noqa: E402

# _call_via_*: only agbcc's output calls these
LABEL = re.compile(r'^(?!_call_via_)([A-Za-z_]\w*):', re.M)
CORPUS = ['src/**/*.S', 'src/**/*.s', 'src/**/*.inc', 'src/**/*.c', 'src/**/*.h', 'src/**/*.ld', 'src/**/*.json',
          'src/**/*.jsonc', 'src/linker.ld', 'tmp/generated/**/*.S', 'tmp/generated/**/*.inc',
          'tools/*.py', 'tools/gxda/*.py']


def inner_labels(sources: dict) -> dict:
    """{file: [labels after the first]} for function sources with more than one."""
    out = {}
    for rel in sources.values():
        f = os.path.join(paths.FUNC_DIR, rel + '.S')
        labs = LABEL.findall(open(f).read())
        if len(labs) > 1:
            out[f] = labs[1:]
    return out


def users(names: set) -> dict:
    """{name: set of files that mention it}."""
    out = {n: set() for n in names}
    word = re.compile(r'\b[A-Za-z_]\w*\b')
    for pat in CORPUS:
        for f in glob.glob(os.path.join(paths.ROOT, pat), recursive=True):
            if os.path.abspath(f) == os.path.abspath(__file__):
                continue    # its docstring's example
            try:
                text = open(f, errors='ignore').read()
            except (IsADirectoryError, FileNotFoundError):
                continue
            for w in set(word.findall(text)) & names:
                out[w].add(os.path.abspath(f))
    return out


def demote(text: str, names: list) -> str:
    for n in names:
        text = re.sub(r'(?<![\w.])' + n + r'\b', '.L_' + n, text)
    return text


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--dry-run', action='store_true')
    args = ap.parse_args()
    inner = inner_labels(paths.func_sources())
    who = users({n for v in inner.values() for n in v})
    total = files = 0
    for f, labs in sorted(inner.items()):
        own = [n for n in labs if who[n] <= {os.path.abspath(f)}]
        if not own:
            continue
        total += len(own)
        files += 1
        if not args.dry_run:
            text = demote(open(f).read(), own)
            open(f, 'w').write(text)
    print(f'{total} labels in {files} files demoted' + (' (dry run)' if args.dry_run else ''))
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Compare tmp/generated/ against a baseline copy.

Used to prove that tooling refactors keep regeneration byte-identical:
    python3 tools/check_generated.py <baseline-dir>

Exits nonzero if any file differs or is missing/unexpected.
"""

import difflib
import os
import sys


def main() -> int:
    if len(sys.argv) != 2:
        print(__doc__, file=sys.stderr)
        return 2
    base_dir = sys.argv[1]
    cur_dir = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                           'tmp', 'generated')

    def walk(root):
        found = {}
        for dirpath, _dirnames, filenames in os.walk(root):
            for name in filenames:
                full = os.path.join(dirpath, name)
                found[os.path.relpath(full, root)] = full
        return found

    base = walk(base_dir)
    cur = walk(cur_dir)
    ok = True

    for rel in sorted(base.keys() | cur.keys()):
        if rel not in cur:
            print(f'MISSING in current: {rel}')
            ok = False
            continue
        if rel not in base:
            print(f'NEW (not in baseline): {rel}')
            ok = False
            continue
        with open(base[rel], encoding='utf-8', errors='replace') as f:
            base_lines = f.readlines()
        with open(cur[rel], encoding='utf-8', errors='replace') as f:
            cur_lines = f.readlines()
        if base_lines != cur_lines:
            ok = False
            diff = difflib.unified_diff(base_lines, cur_lines, fromfile=f'baseline/{rel}',
                                        tofile=f'current/{rel}', n=1)
            shown = list(diff)[:40]
            print(f'DIFFERS: {rel}')
            sys.stdout.writelines(shown)
            if len(shown) == 40:
                print('  ... (truncated)')
    if ok:
        print('Generated files match baseline.')
        return 0
    return 1


if __name__ == '__main__':
    sys.exit(main())

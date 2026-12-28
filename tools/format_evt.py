#!/usr/bin/env python3
"""Format the event .evt files (whitespace, blank lines, one-line jump branches).

Usable on all files (default) or the paths given.  --check reports unformatted files
without writing; --diff prints a unified diff of what would change without writing.
# comments are preserved.
"""

import argparse
import difflib
import glob
import os
import sys

from gxda import eventfile, paths


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('files', nargs='*', help='.evt files (default: src/data/events/*.evt)')
    parser.add_argument('--check', action='store_true', help='check without writing')
    parser.add_argument('--diff', action='store_true', help='show a unified diff without writing')
    args = parser.parse_args()
    files = args.files or sorted(glob.glob(os.path.join(paths.DATA_DIR, 'events', '*.evt')))
    changed = []
    for path in files:
        with open(path, encoding='utf-8') as f:
            src = f.read()
        out = eventfile.format_evt(src)
        if out == src:
            continue
        changed.append(path)
        if args.diff:
            sys.stdout.writelines(difflib.unified_diff(
                src.splitlines(keepends=True), out.splitlines(keepends=True),
                fromfile=path, tofile=path + ' (formatted)'))
        elif not args.check:
            with open(path, 'w', encoding='utf-8') as f:
                f.write(out)
    if args.check and changed:
        for path in changed:
            print(f'{path}: needs formatting')
        return 1
    if args.diff:
        return 1 if changed else 0
    if not args.check:
        print(f'formatted {len(changed)} file(s)')
    return 0


if __name__ == '__main__':
    sys.exit(main())

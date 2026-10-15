#!/usr/bin/env python3
"""Replace part of a raw `.incbin "original.gba", OFF, LEN` slice with an
include: finds the slice covering [offset, offset + size) in main.S or any
.S file under src/asm, and splits it into raw-before / include / raw-after.

  python3 tools/splice_include.py OFFSET SIZE 'INCLUDE LINE' [...]
  (arguments in groups of three; offsets and sizes accept 0x...)

As a module: splice(offset, size, line) -> path of the edited file."""

import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from coverage import eval_expr  # noqa: E402
from gxda import paths  # noqa: E402

INCBIN = re.compile(r'^(\s*)\.incbin\s+"original\.gba",\s*([^,@]+?)\s*,\s*([^@\n]+?)\s*(@.*)?$', re.M)


def _raw(start: int, end: int, indent: str) -> str:
    return f'{indent}.incbin "original.gba", 0x{start:X}, 0x{end - start:X}\n' if end > start else ''


def splice(offset: int, size: int, line: str) -> str:
    files = [os.path.join(paths.ASM_DIR, 'main.S')] + sorted(
        glob.glob(os.path.join(paths.ASM_DIR, '**', '*.S'), recursive=True))
    for path in files:
        text = open(path, encoding='utf-8').read()
        for m in INCBIN.finditer(text):
            start, length = eval_expr(m[2]), eval_expr(m[3])
            if start is None or length is None:
                continue
            end = start + length
            if start <= offset and offset + size <= end:
                indent = m[1]
                new = (_raw(start, offset, indent) + f'{indent}{line.strip()}\n'
                       + _raw(offset + size, end, indent))
                stop = m.end() + (1 if text[m.end():m.end() + 1] == '\n' else 0)
                with open(path, 'w', encoding='utf-8') as f:
                    f.write(text[:m.start()] + new + text[stop:])
                return path
    raise SystemExit(f'no raw slice covers 0x{offset:X}..0x{offset + size:X}')


def main() -> int:
    args = sys.argv[1:]
    assert args and len(args) % 3 == 0, __doc__
    for i in range(0, len(args), 3):
        print(splice(int(args[i], 0), int(args[i + 1], 0), args[i + 2]))
    return 0


if __name__ == '__main__':
    sys.exit(main())

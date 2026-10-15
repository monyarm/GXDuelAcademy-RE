#!/usr/bin/env python3
"""Generate math_tables.S: lookup tables the game computes from formulas.

  sine_table   file 0x17F4578, 128 s16: int(256 * sin(2 pi i / 128))
  toupper_table (toupper_table.S) file 0x17D7BD4, 256 bytes: Windows-1252
               upper case by byte arithmetic: 0x60-0x7A and 0xE0-0xFE - 0x20,
               0x9A / 0x9C / 0x9E - 0x10, 0xFF -> 0x9F (_F_080026DC ...)"""

import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

SINE_STEPS = 128


def upper(c: int) -> int:
    if 0x60 <= c <= 0x7A or 0xE0 <= c <= 0xFE:
        return c - 0x20
    if c in (0x9A, 0x9C, 0x9E):
        return c - 0x10
    return 0x9F if c == 0xFF else c


def main() -> int:
    w = asmout.Writer().raw(asmout.header('format_math_tables.py')).label('sine_table')
    w.hwords([int(256 * math.sin(2 * math.pi * i / SINE_STEPS)) & 0xFFFF for i in range(SINE_STEPS)])
    asmout.write_file(paths.generated('math_tables.S'), w.text())
    w = asmout.Writer().raw(asmout.header('format_math_tables.py')).label('toupper_table')
    w.bytes([upper(c) for c in range(256)])
    asmout.write_file(paths.generated('toupper_table.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

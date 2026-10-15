#!/usr/bin/env python3
"""Generate math_tables.S: lookup tables the game computes from formulas.

  sine_table   file 0x17F4578, 128 s16: int(256 * sin(2 pi i / 128))"""

import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

SINE_STEPS = 128


def main() -> int:
    w = asmout.Writer().raw(asmout.header('format_math_tables.py')).label('sine_table')
    w.hwords([int(256 * math.sin(2 * math.pi * i / SINE_STEPS)) & 0xFFFF for i in range(SINE_STEPS)])
    asmout.write_file(paths.generated('math_tables.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

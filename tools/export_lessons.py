#!/usr/bin/env python3
"""Extract the lesson topic table into src/data/lessons.json (committed source data,
ROM-derived): [chapter, ...], each chapter a list of its topics' values.

ROM: file 0x17FD6AC (lesson_chapter_start), u16 first topic of each of the
11 chapters then the topic count (_F_080E96FC, _F_080E971C), followed by
lesson_topic_values, one u16 per topic read through __modsi3 (_F_080E97B4,
_F_080EA084; meaning not traced).  The start table is derived from the
chapter lengths.  Never overwrites unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'lessons.json')
START, CHAPTERS = 0x17FD6AC, 11


def extract() -> list:
    starts = struct.unpack(f'<{CHAPTERS + 1}H', rom.read(START, 2 * (CHAPTERS + 1)))
    values = struct.unpack(f'<{starts[-1]}H', rom.read(START + 2 * (CHAPTERS + 1), 2 * starts[-1]))
    return [list(values[a:b]) for a, b in zip(starts, starts[1:])]


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(' ' + json.dumps(c) for c in extract()) + '\n]\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

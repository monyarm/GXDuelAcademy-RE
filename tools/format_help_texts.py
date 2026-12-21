#!/usr/bin/env python3
"""Generate help_texts_strings.S (the string pool, file 0x147D2AA, included
from system_string.S) and help_texts_table.S (0x17EFB0C) from
src/data/help_texts.json; layout in export_help_texts.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, strtab, textcodec  # noqa: E402

from export_help_texts import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    ids = sorted(data, key=int)
    head = asmout.header('format_help_texts.py')
    os.makedirs(paths.generated('include/cdata'), exist_ok=True)
    s = cdata.CData().label('help_texts')
    labels = strtab.emit_strings(s, 'help_text', [data[i] for i in ids])
    # offsets into the pool as numbers: the pool is another object, and GAS cannot subtract
    # symbols of two objects (each string is its bytes + NUL, padded to even)
    t = cdata.CData().label('help_text_table')
    off = 0
    for i in ids:
        t.words32([int(i), off])
        n = len(textcodec.encode(strtab.join_lines(data[i]), terminator=True))
        off += n + (n & 1)
    asmout.write_file(paths.generated('include/cdata/help_texts_strings.inc'), s.render('format_help_texts.py', include_header=False))
    asmout.write_file(paths.generated('c_src/help_texts_table.c'),
                      t.render('format_help_texts.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

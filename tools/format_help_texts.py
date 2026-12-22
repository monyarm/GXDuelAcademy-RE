#!/usr/bin/env python3
"""Generate help_texts_strings.S (the string pool, file 0x147D2AA, included
from system_string.S) and help_texts_table.S (0x17EFB0C) from
src/data/help_texts.json; layout in export_help_texts.py."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, regiondata, strtab  # noqa: E402

import export_help_texts  # noqa: E402


def load(region: str) -> dict:
    return regiondata.load('help_texts', export_help_texts.extract, region)


def strings_cdata(region: str) -> cdata.CData:
    data = load(region)
    s = cdata.CData().label('help_texts')
    strtab.emit_strings(s, 'help_text', [data[i] for i in sorted(data, key=int)], region)
    return s


def table_cdata(region: str) -> cdata.CData:
    """Offsets into the pool as numbers: the pool is another object, and GAS cannot subtract
    symbols of two objects."""
    strings = strings_cdata(region)
    t = cdata.CData().label('help_text_table')
    for k, i in enumerate(sorted(load(region), key=int)):
        t.words32([int(i), strings.label_offset(f'help_text_{k}')])
    return t


def main() -> int:
    asmout.write_file(paths.generated('include/cdata/help_texts_strings.inc'),
                      cdata.render_regions(strings_cdata, 'format_help_texts.py', include_header=False))
    asmout.write_file(paths.generated('c_src/help_texts_table.c'),
                      cdata.render_regions(table_cdata, 'format_help_texts.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

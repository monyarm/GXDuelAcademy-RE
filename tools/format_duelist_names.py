#!/usr/bin/env python3
"""Generate the duelist names string object as C data from the debug menu
names in src/data/debug_menu.json and src/data/duelist_names.json."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

import format_debug_menu  # noqa: E402

INPUT = os.path.join(paths.DATA_DIR, 'duelist_names.json')
OUTPUT = paths.generated('c_src/data/text/duelist_names.c')


def main() -> int:
    with open(format_debug_menu.JSON, encoding='utf-8') as f:
        debug_menu = json.load(f)
    with open(INPUT, encoding='utf-8') as f:
        data = json.load(f)
    cd = format_debug_menu.strings_cdata(debug_menu)
    for entry in data['entries']:
        cdata.emit_entry(cd, entry)
    os.makedirs(os.path.dirname(OUTPUT), exist_ok=True)
    with open(OUTPUT, 'w', encoding='utf-8') as f:
        f.write(cd.render('format_duelist_names.py'))
    print(f'Generated {OUTPUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

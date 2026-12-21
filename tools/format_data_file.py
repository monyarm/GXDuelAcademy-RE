#!/usr/bin/env python3
"""Render an ordered data JSON file (src/data/misc/<name>.json) to C data."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402


def main() -> int:
    if len(sys.argv) != 3:
        raise SystemExit('usage: format_data_file.py <input.json> <output.c>')
    src, out = sys.argv[1], sys.argv[2]
    with open(src, encoding='utf-8') as f:
        data = json.load(f)
    cd = cdata.CData()
    for entry in data['entries']:
        cdata.emit_entry(cd, entry)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        stem = os.path.splitext(os.path.basename(out))[0]
        f.write(cd.render('format_data_file.py', anon_name=f'cdata_prefix_{stem}'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

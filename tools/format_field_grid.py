#!/usr/bin/env python3
"""Generate field_grid.S (file 0x17D5F74..0x17D6184) from
src/data/field_grid.json; layout in export_field_grid.py.  Labels:
field_zone_cells (cells), field_cell_zones (grid)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_field_grid import OUT as JSON  # noqa: E402


def pairs(rows) -> list:
    return [v & 0xFFFFFFFF for row in rows for p in row for v in p]


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_field_grid.py'))
    w.label('field_zone_cells').words(pairs(data['cells'])).label('field_cell_zones').words(pairs(data['grid']))
    asmout.write_file(paths.generated('field_grid.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

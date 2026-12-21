#!/usr/bin/env python3
"""Generate island_areas.S (file 0x17D7A48..0x17D7AFC: the menu lists, then
table_17D7A7C) from src/data/island_areas.json; layout in
export_island_areas.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, locations, paths  # noqa: E402

from export_island_areas import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        areas = json.load(f)
    code = {(r['area'], r['name']): r['code'] for r in locations.load()}
    w = cdata.CData()
    for k, a in enumerate(areas):
        w.label(f'island_area_menu_{k}').hwords16([code[(a['area'], n)] for n in a['menu']])
    w.balign(4).label('table_17D7A7C')
    for k, a in enumerate(areas):
        w.hwords16(a['pin'])
        w.words32([code[(a['area'], a['entrance'])]])
        w.expr_words([f'(u32)island_area_menu_{k}'], [f'island_area_menu_{k}'])
        w.words32([len(a['menu'])])
    asmout.write_file(paths.generated('c_src/island_areas.c'),
                      w.render('format_island_areas.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

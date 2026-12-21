#!/usr/bin/env python3
"""Generate npc_schedules.S (file 0x13F6020) and npc_schedule_selector.S
(0x17D7504) from src/data/npc_schedules.json; layout in
export_npc_schedules.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths  # noqa: E402
from gxda.events import enums  # noqa: E402

from export_npc_schedules import FIRST_SELECTED, OUT as JSON, ROW, keys, periods  # noqa: E402


def _rows_and_ids():
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    en = enums()
    chars, rooms = en['character'][1], en['room'][1]
    rows = d['unused'] + [d['schedules'][k] for k in keys(periods())]
    return rows, chars, rooms


def schedule_cdata() -> cdata.CData:
    rows, chars, rooms = _rows_and_ids()
    cd = cdata.CData().label('npc_schedules')
    for r in rows:
        data = [0] * ROW
        for c, v in r.items():
            data[chars[c] if isinstance(c, str) and not c.isdigit() else int(c)] = rooms[v] if isinstance(v, str) else v
        cd.bytes(data)
    return cd


def selector_cdata() -> cdata.CData:
    rows, _, _ = _rows_and_ids()
    return cdata.CData().label('npc_schedule_selector').bytes(
        [i + FIRST_SELECTED for i in range(len(rows) - FIRST_SELECTED)])


def main() -> int:
    asmout.write_file(paths.generated('c_src/npc_schedules.c'),
                      schedule_cdata().render('format_npc_schedules.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

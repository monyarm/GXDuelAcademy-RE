#!/usr/bin/env python3
"""Generate room_menus.S (room_menu_lengths + room_menu_options, file 0x17D70BC) from
src/data/room_menus.json; layout in export_room_menus.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_room_menus import CANCEL, OUT as JSON, ROW  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        menus = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_room_menus.py'))
    w.label('room_menu_lengths').bytes([len(m) for m in menus])
    w.label('room_menu_options').bytes([v for m in menus for v in (m + [CANCEL] + [0] * ROW)[:ROW]])
    asmout.write_file(paths.generated('room_menus.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

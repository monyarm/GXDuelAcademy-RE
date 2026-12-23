#!/usr/bin/env python3
"""Extract the room screen's action menus into src/data/room_menus.json (committed source data,
ROM-derived): one list of option ids per menu.

ROM: file 0x17D70BC, one u8 option count per menu (renderRoomMenu, indexed by the
menu id at RoomState+0x148), then one 5-byte row per menu (RoomMenuInputHandler):
the menu's options, then 5 (cancel), zero-padded.  Option ids: 1 "Use PDA",
2 "Go to sleep", 3 "Look at tutorial", 4 "Timed Duel" (their labels are the menu's
row of room_menu_texts, text ids 55, 57, 56, 61).  The menu count is where the rows
reach the next table (rank_texts at 0x17D70D0).  Never overwrites unless --force."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'room_menus.json')
START, END, ROW, CANCEL = 0x17D70BC, 0x17D70D0, 5, 5


def extract() -> list:
    n = (END - START) // (ROW + 1)       # counts + rows, the rest is alignment
    counts = rom.read(START, n)
    rows = rom.read(START + n, n * ROW)
    out = []
    for i, c in enumerate(counts):
        row = list(rows[i * ROW:(i + 1) * ROW])
        assert row[c] == CANCEL and not any(row[c + 1:]), (i, row)
        out.append(row[:c])
    return out


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(' ' + json.dumps(m) for m in extract()) + '\n]\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

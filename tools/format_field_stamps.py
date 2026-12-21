#!/usr/bin/env python3
"""Generate field_stamps.S (file 0x17EC6F0..0x17ED9D4) from
src/data/field_stamps.json; layout in export_field_stamps.py.  Piece
offsets are recomputed from the piece lengths.  Labels:
field_<mode>_pieces[_<player>], field_<mode>_areas, field_<mode>_map,
field_b_piece_ptrs."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths  # noqa: E402

from export_field_stamps import MODES, SLOTS, SMALL_SLOTS  # noqa: E402
from export_field_stamps import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    w = cdata.CData()
    for mode, (blobs, counted, _, _, slot_sizes) in MODES.items():
        m = data[mode]
        lists = m['pieces'] if len(blobs) > 1 else [m['pieces']]
        offsets = []
        for b, pieces in enumerate(lists):
            w.label(f'field_{mode}_pieces' + (f'_{b}' if len(blobs) > 1 else ''))
            offs, pos = [], 0
            for piece in pieces:
                offs.append(pos // 2)
                if counted:
                    w.hwords16([len(piece)])
                    pos += 2
                for x, y, tile in piece:
                    w.bytes([x, y]).hwords16([tile])
                    pos += 4
            offsets.append(offs)
        if counted:
            labels = [f'field_{mode}_pieces_{b}' for b in range(len(blobs))]
            w.label(f'field_{mode}_piece_ptrs').expr_words(
                [f'(u32){x}' for x in labels], labels)
        w.label(f'field_{mode}_areas')
        for row in m['areas']:
            for pos, wd, ht in row:
                w.hwords16([pos]).bytes([wd, ht])
        w.label(f'field_{mode}_map')
        for p, row in enumerate(m['map']):
            assert len(row) == SLOTS, mode
            offs = offsets[p if len(blobs) > 1 else 0]
            for i, (piece, flip, area) in enumerate(row):
                if not counted:
                    size = len((m['pieces'])[piece])
                    assert size == slot_sizes[i >= SMALL_SLOTS], f'{mode} slot {i}: piece {piece} has {size} tiles'
                w.hwords16([offs[piece] | flip << 10 | area << 12])
    asmout.write_file(paths.generated('c_src/field_stamps.c'),
                      w.render('format_field_stamps.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

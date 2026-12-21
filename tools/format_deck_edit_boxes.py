#!/usr/bin/env python3
"""Generate deck_edit_boxes.S (file 0x17EFA54..0x17EFB0C) from
src/data/deck_edit_boxes.json; layout in export_deck_edit_boxes.py.
Labels: deck_edit_columns, deck_edit_boxes."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_deck_edit_boxes import OUT as JSON, PIECES  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    cd = cdata.CData().label('deck_edit_columns').hwords16(d['columns']).label('deck_edit_boxes')
    for box in d['boxes']:
        assert len(box) <= PIECES
        cd.words32([len(box)])
        for t, x, y, attr in box + [[0, 0, 0, 0]] * (PIECES - len(box)):
            cd.bytes([t, x | y << 4]).hwords16([attr])
    out = paths.generated('c_src/deck_edit_boxes.c')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(cd.render('format_deck_edit_boxes.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Generate deck_edit_boxes.S (file 0x17EFA54..0x17EFB0C) from
src/data/deck_edit_boxes.json; layout in export_deck_edit_boxes.py.
Labels: deck_edit_columns, deck_edit_boxes."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_deck_edit_boxes import OUT as JSON, PIECES  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_deck_edit_boxes.py')).label('deck_edit_columns')
    w.hwords(d['columns']).label('deck_edit_boxes')
    for box in d['boxes']:
        assert len(box) <= PIECES
        w.words([len(box)])
        for t, x, y, attr in box + [[0, 0, 0, 0]] * (PIECES - len(box)):
            w.bytes([t, x | y << 4]).hwords([attr])
    asmout.write_file(paths.generated('deck_edit_boxes.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Generate field_positions.S (file 0x17D643E..0x17D6EC0) from
src/data/field_positions.json; layout in export_field_positions.py.
Labels: field_positions_<k> per table, field_position_sequence."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_field_positions import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    cd = cdata.CData().balign(4)
    for k, table in enumerate(data['tables']):
        cd.label(f'field_positions_{k}')
        for row in table:
            cd.words32([v for p in row for v in p])
    cd.label('field_position_sequence').words32(data['sequence'])
    out = paths.generated('c_src/field_positions.c')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(cd.render('format_field_positions.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

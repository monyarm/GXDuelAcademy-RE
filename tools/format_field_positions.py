#!/usr/bin/env python3
"""Generate field_positions.S (file 0x17D643E..0x17D6EC0) from
src/data/field_positions.json; layout in export_field_positions.py.
Labels: field_positions_<k> per table, field_position_sequence."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_field_positions import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_field_positions.py')).balign(4)
    for k, table in enumerate(data['tables']):
        w.label(f'field_positions_{k}')
        for row in table:
            w.words([v for p in row for v in p])
    w.label('field_position_sequence').words(data['sequence'])
    asmout.write_file(paths.generated('field_positions.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

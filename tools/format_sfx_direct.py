#!/usr/bin/env python3
"""Generate sfx_direct.S (file 0xF2710: the built-in sound effect records,
their one-note tracks and the padding to 16 bytes) from
src/data/sfx_direct.json; format in tools/export_sfx_direct.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_sfx_direct import OUT as JSON, SLOT, track  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        sfx = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_sfx_direct.py')).label('sfx_direct_table')
    for k, e in enumerate(sfx):
        w.words([f'sfx_direct_{k}_track' if i == SLOT else 0 for i in range(8)]).bytes(e['params'])
    for k, e in enumerate(sfx):
        w.label(f'sfx_direct_{k}_track').bytes(track(e['sample'], e['volume']))
    w.balign(16)
    asmout.write_file(paths.generated('sfx_direct.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

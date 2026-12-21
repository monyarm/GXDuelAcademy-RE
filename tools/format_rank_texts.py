#!/usr/bin/env python3
"""Generate rank_texts.S (rank_texts_up/_same/_down, file 0x17D70D0) from
src/data/rank_texts.json; layout in export_rank_texts.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_rank_texts import KINDS, OUT as JSON  # noqa: E402


def build_cdata() -> cdata.CData:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    cd = cdata.CData()
    for k in KINDS:
        cd.label(f'rank_texts_{k}').hwords16(d[k])
    return cd


def main() -> int:
    out = paths.generated('include/cdata/rank_texts.inc')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(build_cdata().render('format_rank_texts.py', include_header=False))
    return 0


if __name__ == '__main__':
    sys.exit(main())

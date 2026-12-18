#!/usr/bin/env python3
"""Generate rank_texts.S (rank_texts_up/_same/_down, file 0x17D70D0) from
src/data/rank_texts.json; layout in export_rank_texts.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_rank_texts import KINDS, OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_rank_texts.py'))
    for k in KINDS:
        w.label(f'rank_texts_{k}').hwords(d[k])
    asmout.write_file(paths.generated('rank_texts.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Generate duel_ids.S (file 0x142C760: the per-id pair index, then the
shared pairs) from src/data/duel_ids.json; format in
tools/export_duel_ids.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_duel_ids import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        ids = json.load(f)
    idx, pairs = [], []
    for k, e in enumerate(ids):
        if k and e == ids[k - 1]:
            idx.append(idx[-1])
        else:
            idx.append(len(pairs))   # halfword index of the pair
            pairs += [e[0] << 12 | e[1], e[2]]
    cd = cdata.CData().balign(16).label('duel_id_pair_index').hwords16(idx)
    cd.label('duel_id_pairs').hwords16(pairs).balign(16)
    out = paths.generated('c_src/duel_ids.c')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(cd.render('format_duel_ids.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

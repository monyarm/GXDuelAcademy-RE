#!/usr/bin/env python3
"""Generate duel_ids.S (file 0x142C760: the per-id pair index, then the
shared pairs) from src/data/duel_ids.json; format in
tools/export_duel_ids.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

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
    w = asmout.Writer().raw(asmout.header('format_duel_ids.py')).balign(16)
    w.label('duel_id_pair_index').hwords(idx)
    w.label('duel_id_pairs').hwords(pairs).balign(16)
    asmout.write_file(paths.generated('duel_ids.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

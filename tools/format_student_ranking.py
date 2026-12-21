#!/usr/bin/env python3
"""Generate student_ranking.S (student_ranking_histogram + student_ranking_scores,
file 0x17D73F8) from src/data/student_ranking.json; layout in
export_student_ranking.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_student_ranking import OUT as JSON  # noqa: E402


def build_cdata() -> cdata.CData:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    cd = cdata.CData().label('student_ranking_histogram').bytes(d['histogram'])
    cd.label('student_ranking_scores').hwords16([v for p in d['scores'] for v in p])
    return cd


def main() -> int:
    out = paths.generated('include/cdata/student_ranking.inc')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(build_cdata().render('format_student_ranking.py', include_header=False))
    return 0


if __name__ == '__main__':
    sys.exit(main())

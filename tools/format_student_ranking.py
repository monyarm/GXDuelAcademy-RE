#!/usr/bin/env python3
"""Generate student_ranking.S (student_ranking_histogram + student_ranking_scores,
file 0x17D73F8) from src/data/student_ranking.json; layout in
export_student_ranking.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_student_ranking import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        d = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_student_ranking.py'))
    w.label('student_ranking_histogram').bytes(d['histogram'])
    w.label('student_ranking_scores').hwords([v for p in d['scores'] for v in p])
    asmout.write_file(paths.generated('student_ranking.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

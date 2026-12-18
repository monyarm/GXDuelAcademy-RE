#!/usr/bin/env python3
"""Generate lessons.S (lesson_chapter_start + lesson_topic_values, file
0x17FD6AC) from src/data/lessons.json; layout in export_lessons.py."""

import itertools
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_lessons import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        chapters = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_lessons.py'))
    w.label('lesson_chapter_start').hwords([0] + list(itertools.accumulate(len(c) for c in chapters)))
    w.label('lesson_topic_values').hwords([v for c in chapters for v in c])
    asmout.write_file(paths.generated('lessons.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

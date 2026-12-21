#!/usr/bin/env python3
"""Generate lessons.S (lesson_chapter_start + lesson_topic_values, file
0x17FD6AC) from src/data/lessons.json, and lesson_titles.S (the chapter and
topic title pointer table at file 0x17FD75C) from src/data/lesson_titles.json."""

import itertools
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_lessons import OUT as JSON  # noqa: E402

TITLES_JSON = os.path.join(paths.DATA_DIR, 'lesson_titles.json')


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        chapters = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_lessons.py'))
    w.label('lesson_chapter_start').hwords([0] + list(itertools.accumulate(len(c) for c in chapters)))
    w.label('lesson_topic_values').hwords([v for c in chapters for v in c])
    asmout.write_file(paths.generated('lessons.S'), w.text())

    with open(TITLES_JSON, encoding='utf-8') as f:
        titles = json.load(f)
    t = asmout.Writer().raw(asmout.header('format_lessons.py'))
    t.label('lesson_titles')
    t.words(['NULL'] + titles['chapter_titles'] + titles['topic_titles'])
    asmout.write_file(paths.generated('lesson_titles.S'), t.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

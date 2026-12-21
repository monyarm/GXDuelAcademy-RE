#!/usr/bin/env python3
"""Generate lessons.c (lesson_chapter_start + lesson_topic_values, file
0x17FD6AC) from src/data/lessons.json; titles_cdata() builds the chapter and
topic title pointer table (file 0x17FD75C) for format_data_file.py."""

import itertools
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths  # noqa: E402

from export_lessons import OUT as JSON  # noqa: E402

TITLES_JSON = os.path.join(paths.DATA_DIR, 'lesson_titles.json')


def titles_cdata() -> cdata.CData:
    with open(TITLES_JSON, encoding='utf-8') as f:
        titles = json.load(f)
    names = titles['chapter_titles'] + titles['topic_titles']
    return cdata.CData().label('lesson_titles').expr_words(
        ['0'] + [f'(u32){name}' for name in names], names)


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        chapters = json.load(f)
    w = cdata.CData().label('lesson_chapter_start').hwords16([0] + list(itertools.accumulate(len(c) for c in chapters)))
    w.label('lesson_topic_values').hwords16([v for c in chapters for v in c])
    asmout.write_file(paths.generated('c_src/lessons.c'), w.render('format_lessons.py'))

    titles_cdata()
    return 0


if __name__ == '__main__':
    sys.exit(main())

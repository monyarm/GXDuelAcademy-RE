"""The pointers to the lesson titles (src/data/lesson_titles.json), for tools/format_data_file.py."""

import json
import os

from gxda import cdata, paths

TITLES_JSON = os.path.join(paths.DATA_DIR, 'lesson_titles.json')


def titles_cdata() -> cdata.CData:
    with open(TITLES_JSON, encoding='utf-8') as f:
        titles = json.load(f)
    names = titles['chapter_titles'] + titles['topic_titles']
    return cdata.CData().label('lesson_titles').expr_words(
        ['0'] + [f'(u32){name}' for name in names], names)

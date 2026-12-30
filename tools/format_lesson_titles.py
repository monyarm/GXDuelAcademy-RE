"""The lesson titles (src/data/lesson_titles.json): the pointers to them for tools/format_data_file.py,
and lesson_titles.h for tools/format_enums.py."""

import glob
import json
import os
import re

from gxda import cdata, paths

TITLES_JSON = os.path.join(paths.DATA_DIR, 'lesson_titles.json')


# lessons and puzzles are numbered from 1 and 0, and the tables of the code start there
CHAPTERS, TOPICS = 'lesson_chapter_titles', 'lesson_topic_titles'


def load() -> dict:
    with open(TITLES_JSON, encoding='utf-8') as f:
        return json.load(f)


def titles_cdata() -> cdata.CData:
    titles = load()
    cd = cdata.CData().expr_words(['0'])
    for label, key in (CHAPTERS, 'chapter_titles'), (TOPICS, 'topic_titles'):
        cd.label(label).expr_words([f'(u32){name}' for name in titles[key]], titles[key])
    return cd


def header(banner: str) -> str:
    """TOPIC_WITH_<n>_CARDS_CASES: the topics whose title has n card ids (%c1234) to replace by names."""
    texts = {}
    for path in glob.glob(os.path.join(paths.DATA_DIR, 'strings', '*.json')):
        with open(path, encoding='utf-8') as f:
            texts.update({e['label']: e['en'] for e in json.load(f)['entries'] if 'label' in e and 'en' in e})
    topics = {}
    for n, name in enumerate(load()['topic_titles']):
        topics.setdefault(len(re.findall(r'%c\d{4}', texts[name])), []).append(n)
    assert max(topics) <= 3, 'ShowPuzzleTitle replaces up to 3 card ids'
    return '\n'.join([banner, '#ifndef LESSON_TITLES_H', '#define LESSON_TITLES_H', '',
                      '/* not const: the code reads an entry again after a call */',
                      f'extern const char *{CHAPTERS}[];', f'extern const char *{TOPICS}[];', '',
                      *(f'#define TOPIC_WITH_{count}_CARD{"S" * (count > 1)}_CASES '
                        + ' '.join(f'case {n}:' for n in topics.get(count, []))
                        for count in (1, 2, 3)), '', '#endif', ''])

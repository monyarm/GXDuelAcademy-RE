"""The duel list (src/data/duel_ids.json): one entry per duel id, in id order.

  {"opponent": c}             a normal duel, named after its opponent
  {"name": n, "opponent": c}  a story duel; code may treat its id specially
  {"exam": topic}             a practical exam duel against the proctor, exam_<topic>
  {"pool": deck}              a duel against a generic deck (deck_pool_table)
  {"same_as": name}           an unused id with the pair of a named duel

A character is a slug of the event scripts, a number where it has no name, and
left out for id 0.  The ROM pair is {u16 type << 12 | value, u16 n}: n is the
exam's topic, or the running number of a story duel (which no code reads)."""

import json
import os

from . import paths

JSON = os.path.join(paths.DATA_DIR, 'duel_ids.json')
CHARACTER, POOL, EXAM = 2, 3, 5   # duel types, D_097D8098


def load() -> list:
    with open(JSON, encoding='utf-8') as f:
        return json.load(f)


def names(entries: list) -> dict:
    """duel id -> name, for the ids that have one."""
    out = {}
    for i, e in enumerate(entries):
        name = e.get('name') or ('exam_' + e['exam'] if 'exam' in e else e.get('opponent'))
        if isinstance(name, str):
            assert name not in out.values(), f'duel_ids.json: two duels are named {name}'
            out[i] = name
    return out


def pairs(entries: list, characters: dict) -> list:
    """(type << 12 | value, n) per duel id; characters: slug -> id."""
    def character(c) -> int:
        assert isinstance(c, int) or c in characters, f'duel_ids.json: unknown character {c}'
        return c if isinstance(c, int) else characters[c]

    by_name, story, exams = {}, 0, 0
    label = names(entries)
    for i, e in enumerate(entries):
        if 'same_as' in e:
            continue
        if 'exam' in e:
            pair = (EXAM << 12 | character('proctor'), exams)
            exams += 1
        elif 'pool' in e:
            pair = (POOL << 12 | e['pool'], 0)
        else:
            story += 'name' in e
            pair = (CHARACTER << 12 | character(e.get('opponent', 0)), story if 'name' in e else 0)
        by_name[label.get(i, i)] = pair
    return [by_name[e['same_as']] if 'same_as' in e else by_name[label.get(i, i)] for i, e in enumerate(entries)]

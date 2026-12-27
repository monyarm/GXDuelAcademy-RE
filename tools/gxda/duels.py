"""The duel list (src/data/duels.json): one entry per duel id, in id order.

Every entry carries its explicit `id` and a `kind` (`normal`, `story`, `exam`, `pool` or
`same_as`); the loader checks both against the entry's fields and position.

  {"opponent": c}             a normal duel, named after its opponent
  {"name": n, "opponent": c}  a story duel; code may treat its id specially
  {"exam": topic}             a practical exam duel against the proctor, exam_<topic>
  {"pool": deck}              a duel against a generic deck (deck_pool_table)
  {"same_as": name}           an unused id with the pair of a named duel

A character is a slug of the event scripts, a number where it has no name, and
left out for id 0.  The ROM pair is {u16 type << 12 | value, u16 n}: n is the
exam's topic, or the running number of a story duel (which no code reads).

Optional fields of a named duel, which the game's code gets as generated names and case lists
(tools/format_enums.py, duels.h / duels.inc):
  "music": song         as in the event scripts; without it, the song follows the LP
  "deck": name          a preset deck (decks/story/<name>.ydk) instead of the opponent's own
  "both_players": true  the player gets that deck too
  "setup": name         power_bond or cyber_end: LP and cards on the field from demo_duels.json
  "scripted": true      the duel plays by itself
Each setup, and "scripted", belongs to exactly one duel; its result is not recorded."""

import json
import os

from . import paths, story_decks

JSON = os.path.join(paths.DATA_DIR, 'duels.json')
CHARACTER, POOL, EXAM = 2, 3, 5   # duel types, duel_runners


def load() -> list:
    with open(JSON, encoding='utf-8') as f:
        entries = json.load(f)
    for i, entry in enumerate(entries):
        assert entry.get('id') == i, f'duels.json: entry {i} has id {entry.get("id")}'
        expected = ('same_as' if 'same_as' in entry else 'exam' if 'exam' in entry
                    else 'pool' if 'pool' in entry else 'story' if 'name' in entry else 'normal')
        assert entry.get('kind') == expected, f'duels.json: entry {i} kind {entry.get("kind")!r}, expected {expected}'
    return entries


def names(entries: list) -> dict:
    """duel id -> name, for the ids that have one."""
    out = {}
    for i, e in enumerate(entries):
        name = e.get('name') or ('exam_' + e['exam'] if 'exam' in e else e.get('opponent'))
        if isinstance(name, str):
            assert name not in out.values(), f'duels.json: two duels are named {name}'
            out[i] = name
    return out


def pairs(entries: list, characters: dict) -> list:
    """(type << 12 | value, n) per duel id; characters: slug -> id."""
    def character(c) -> int:
        assert isinstance(c, int) or c in characters, f'duels.json: unknown character {c}'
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


# The game's switch over the duel songs lists them in this order; other songs follow.
SONG_ORDER = ['occult_duel', 'chazz_duel', 'advice_duel', 'shadow_duel',
              'story_duel_2', 'story_duel', 'festival_duel']


def case_lists(entries: list) -> list:
    """The `case` lines of the switches over the duel id: [(macro name, [line])]."""
    label = names(entries)
    songs = {}
    for i, e in enumerate(entries):
        if 'music' in e:
            songs.setdefault(e['music'], []).append(f'case DUEL_{label[i].upper()}:')
    order = SONG_ORDER + sorted(set(songs) - set(SONG_ORDER))
    music = [' '.join(songs[s]) + f' PlayMusic(MUSIC_{s.upper()}); break;' for s in order if s in songs]
    decks = []
    for i, e in enumerate(entries):
        assert 'deck' in e or 'both_players' not in e, f'duels.json: {label[i]} has both_players but no deck'
        if 'deck' in e:
            macro = 'PRESET_DECK_BOTH' if e.get('both_players') else 'PRESET_DECK'
            count = len(story_decks.read(e['deck']))
            decks.append(f'case DUEL_{label[i].upper()}: {macro}({story_decks.label(e["deck"])}, {count}); break;')
    return [('DUEL_MUSIC_CASES', music), ('PRESET_DECK_CASES', decks)]


def special(entries: list) -> list:
    """(name, duel id) of the duels the game's code handles by themselves."""
    out = []
    for name, key, value in (('POWER_BOND_DUEL', 'setup', 'power_bond'), ('CYBER_END_DUEL', 'setup', 'cyber_end'),
                             ('SCRIPTED_DUEL', 'scripted', True)):
        ids = [i for i, e in enumerate(entries) if e.get(key) == value]
        assert len(ids) == 1, f'duels.json: exactly one duel must have "{key}": {json.dumps(value)}'
        out.append((name, ids[0]))
    assert sum('setup' in e or 'scripted' in e for e in entries) == len(out), 'duels.json: unknown setup'
    # the comparison trees of the assembly functions need this order
    assert out == sorted(out, key=lambda x: x[1]), 'duels.json: power_bond, cyber_end, scripted must keep their order'
    return out

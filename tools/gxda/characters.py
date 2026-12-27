"""characters.json access helpers."""

import json
import os

from gxda import paths, slug

CHARACTERS_JSON = paths.CHARACTERS_JSON

# Duelist portrait slots: one per characters.json entry up to the
# ROM's portrait count (gxda.duelists).  Slots 22..28 follow the CPU
# duelist/deck order rather than character ids; their names come from
# the separate "portrait" key in characters.json.


def load():
    with open(CHARACTERS_JSON, encoding='utf-8') as f:
        return json.load(f)


def name(character: dict, field: str = 'en') -> str:
    """A character's name field: full 'en', 'short', or 'jp'."""
    return character.get('names', {}).get(field, '')


def save(characters: list) -> None:
    with open(CHARACTERS_JSON, 'w', encoding='utf-8') as f:
        json.dump(characters, f, ensure_ascii=False, indent=1)
        f.write('\n')


def portrait_stems(characters: list) -> list:
    """File stems for the portrait slots (count read from the ROM)."""
    from gxda import duelists
    n = duelists.num_portraits()
    assert len(characters) >= n, len(characters)
    names = []
    for i in range(n):
        en = characters[i].get('portrait') or name(characters[i])
        names.append(en if en else f'unknown_{i}')
    stems = slug.unique_slugs(names, strip_escapes=True, fallback='duelist')
    assert len(set(stems)) == len(stems), 'portrait stems are not unique'
    return stems

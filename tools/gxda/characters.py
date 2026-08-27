"""characters.json access helpers."""

import json
import os

from gxda import paths, slug

CHARACTERS_JSON = paths.CHARACTERS_JSON

# Duelist portraits: 29 slots indexed by character id 0..28 (slot 0 is
# the player, sharing Jaden's art block); ids >= 29 have no portrait.
NUM_PORTRAITS = 29
NUM_VARIANTS = 5


def load():
    with open(CHARACTERS_JSON, encoding='utf-8') as f:
        return json.load(f)


def portrait_stems(characters: list) -> list:
    """File stems for the 29 portrait slots (character ids 0..28)."""
    assert len(characters) >= NUM_PORTRAITS, len(characters)
    names = []
    for i in range(NUM_PORTRAITS):
        en = characters[i].get('en', '')
        names.append(en if en else f'unknown_{i}')
    stems = slug.unique_slugs(names, strip_escapes=True, fallback='duelist')
    stems[0] = 'player'
    assert len(set(stems)) == len(stems), 'portrait stems are not unique'
    return stems

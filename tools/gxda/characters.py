"""characters.json access helpers."""

import json
import os

from gxda import paths, slug

CHARACTERS_JSON = paths.CHARACTERS_JSON

# Duelist portraits: 29 slots.  Slots 0..21 match character ids (slot 0
# is the player, sharing Jaden's art block); slots 22..28 follow the CPU
# duelist/deck slot order instead and are named explicitly below
# (identified visually; the character tables have no EN names for most).
NUM_PORTRAITS = 29
NUM_VARIANTS = 5
PORTRAIT_NAMES = {
    22: 'Entourage A',             # Chazz's lackey (JP 取り巻きA)
    23: 'Entourage B',             # Chazz's lackey (JP 取り巻きB)
    24: 'Titan',                   # character id 25 "Shadow Duelist"
    25: 'Sheppard',                # character id 31
    26: 'Proctor',                 # generic exam proctor, character id 35
    27: 'Pharaoh',                 # the cat (JP ファラオ)
    28: 'Beauregard Silhouette',   # blacked-out Beauregard
}


def load():
    with open(CHARACTERS_JSON, encoding='utf-8') as f:
        return json.load(f)


def portrait_stems(characters: list) -> list:
    """File stems for the 29 portrait slots (character ids 0..28)."""
    assert len(characters) >= NUM_PORTRAITS, len(characters)
    names = []
    for i in range(NUM_PORTRAITS):
        en = PORTRAIT_NAMES.get(i) or characters[i].get('en', '')
        names.append(en if en else f'unknown_{i}')
    stems = slug.unique_slugs(names, strip_escapes=True, fallback='duelist')
    stems[0] = 'player'
    assert len(set(stems)) == len(stems), 'portrait stems are not unique'
    return stems

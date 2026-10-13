"""shop.json access helpers."""

import json
import os

from gxda import paths, slug

# 49 art slots in the ROM; slots 0..47 map in array order to shop.json
# packs, slot 48 is the generic pack-pile graphic (see
# tools/export_card_packs.py).
NUM_PACK_SLOTS = 49
EXTRA_PACK_STEM = '_extra'


def load() -> dict:
    """shop.json: {"shopkeepers": [...], "packs": [...]}."""
    with open(paths.SHOP_JSON, encoding='utf-8') as f:
        return json.load(f)


def packs() -> list:
    return load()['packs']


def shopkeepers() -> list:
    return load()['shopkeepers']


def pack_art_stems(packs: list) -> list:
    """File stems for the 49 pack-art slots, in ROM order."""
    assert len(packs) == NUM_PACK_SLOTS - 1, len(packs)
    names = [slug.slugify(p['name']) for p in packs]
    assert len(set(names)) == len(names), 'pack name slugs are not unique'
    return names + [EXTRA_PACK_STEM]

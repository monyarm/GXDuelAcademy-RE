"""Shop data: shop.json (shopkeepers) and shop/<pack slug>.json, one file per booster pack."""

import glob
import json
import os

from gxda import paths, slug

# 49 art slots in the ROM; slots 0..47 are the packs by their "id", slot 48 is the generic pack-pile graphic (see
# tools/export_card_packs.py).
NUM_PACK_SLOTS = 49
EXTRA_PACK_STEM = '_extra'


def load() -> dict:
    """shop.json: {"shopkeepers": [...]}."""
    with open(paths.SHOP_JSON, encoding='utf-8') as f:
        return json.load(f)


def pack_path(pack: dict) -> str:
    return os.path.join(paths.SHOP_DIR, slug.slugify(pack['name']) + '.json')


def packs(directory: str = paths.SHOP_DIR) -> list:
    """The packs in "id" order: the ROM's, the shop's and enum Pack's order."""
    out = []
    for path in glob.glob(os.path.join(directory, '*.json')):
        with open(path, encoding='utf-8') as f:
            pack = json.load(f)
        assert os.path.basename(path) == os.path.basename(pack_path(pack)), \
            f'{path}: the pack is named {pack["name"]!r}, expected {os.path.basename(pack_path(pack))}'
        out.append(pack)
    out.sort(key=lambda p: p['id'])
    assert [p['id'] for p in out] == list(range(NUM_PACK_SLOTS - 1)), \
        f'{directory}: pack ids must be 0..{NUM_PACK_SLOTS - 2}, each once'
    return out


def save_packs(packs: list) -> None:
    os.makedirs(paths.SHOP_DIR, exist_ok=True)
    for i, pack in enumerate(packs):
        with open(pack_path(pack), 'w', encoding='utf-8') as f:
            json.dump({'id': i, **pack}, f, ensure_ascii=False, indent=2)
            f.write('\n')


def shopkeepers() -> list:
    return load()['shopkeepers']


def pack_art_stems(packs: list) -> list:
    """File stems for the 49 pack-art slots, in ROM order."""
    assert len(packs) == NUM_PACK_SLOTS - 1, len(packs)
    names = [slug.slugify(p['name']) for p in packs]
    assert len(set(names)) == len(names), 'pack name slugs are not unique'
    return names + [EXTRA_PACK_STEM]

"""Shop data: shop.json (shopkeepers) and shop/<pack slug>.json, one file per booster pack."""

import glob
import json
import os

from gxda import paths, slug

ROM_PACKS = 48      # the original game's packs, ids 0..47; its art slot after them is the generic pack pile
EXTRA_PACK_STEM = '_extra'


def load() -> dict:
    """shop.json: {"shopkeepers": [...]}."""
    with open(paths.SHOP_JSON, encoding='utf-8') as f:
        return json.load(f)


def pack_path(pack: dict) -> str:
    return os.path.join(paths.SHOP_DIR, slug.slugify(pack['name']) + '.json')


def packs(directory: str = paths.SHOP_DIR) -> list:
    """The packs in the ROM's, the shop's and enum Pack's order: by "id", then those without one by file name."""
    out = []
    for path in glob.glob(os.path.join(directory, '*.json')):
        with open(path, encoding='utf-8') as f:
            pack = json.load(f)
        assert os.path.basename(path) == os.path.basename(pack_path(pack)), \
            f'{path}: the pack is named {pack["name"]!r}, expected {os.path.basename(pack_path(pack))}'
        out.append(pack)
    ids = [p['id'] for p in out if 'id' in p]
    assert len(set(ids)) == len(ids), f'{directory}: a pack id is given twice'
    out.sort(key=lambda p: ('id' not in p, p.get('id', 0), slug.slugify(p['name'])))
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
    """File stems of the pack art, in ROM order: the packs, then the generic pack pile."""
    names = [slug.slugify(p['name']) for p in packs]
    assert len(set(names)) == len(names), 'pack name slugs are not unique'
    return names + [EXTRA_PACK_STEM]


def rom_art_slots() -> dict:
    """{file stem: art slot in the original ROM}; a pack the game does not have is left out."""
    slots = {slug.slugify(p['name']): p['id'] for p in packs() if p.get('id', ROM_PACKS) < ROM_PACKS}
    return {**slots, EXTRA_PACK_STEM: ROM_PACKS}

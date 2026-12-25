"""Type registries (src/data/*.csv): races, attributes, categories,
spell/trap subtypes.

Each CSV is the single source for its packed-word codes, file keys
(icon names / label slugs), and display names. Consumers:
  - format_types.py  -> icon block + name-string runs + .equates
  - export_icons.py  -> which icons to extract/insert, in order
  - format_cards.py / export_cards.py -> stat word packing/unpacking

CSV rules: header row required; '#' lines are comments; blank 'code'
means the entry has no packed-word code yet (e.g. Divine Beast-Type);
blank 'icon' means no icon art exists.  'frame' is the number of the
card frame (gxda.card_frames) cards of the category or type are drawn
in, 'frame_scene' the scene (under src/png) of the big picture's frame;
blank = the category's.  A Token's frame is the last category, which has
no code because no card is one.
"""

import csv
import os

from gxda import paths


class Types:
    def __init__(self):
        self.races = _read('races.csv')          # incl. special races
        self.attributes = _read('attributes.csv')
        self.categories = _read('categories.csv')
        self.subtypes = _read('spelltrap_subtypes.csv')

    # -- lookups by name -------------------------------------------------
    def code_by_name(self, name: str) -> int:
        """Packed-word race code for a race/type display name."""
        return _code(_by_en(self.races, name))

    def attr_code(self, name: str) -> int:
        return _code(_by_en(self.attributes, name, fold=True))

    def category_code(self, name: str) -> int:
        return _code(_by_en(self.categories, name))

    def subtype_code(self, name: str) -> int:
        return _code(_by_en(self.subtypes, name))

    def st_code(self, key: str) -> int:
        """Race-field code for 'spell' / 'trap'."""
        return _code(_by_key(self.races, key))

    # -- lookups by code -------------------------------------------------
    def race_by_code(self, code: int) -> dict:
        return _by_code(self.races, code)

    def attr_name(self, code: int) -> str:
        return _by_code(self.attributes, code)['en']

    def category_name(self, code: int) -> str:
        return _by_code(self.categories, code)['en']

    def subtype_name(self, code: int) -> str:
        return _by_code(self.subtypes, code)['en']

    # -- convenience -------------------------------------------------------
    def icon_races(self) -> list:
        """Race rows that have icon art, in registry order."""
        return [r for r in self.races if r['icon']]

    def coded_races(self) -> list:
        """Race rows with a packed-word code, in registry order."""
        return [r for r in self.races if r['code'] is not None]


def race_keys() -> list:
    """Icon/file keys in registry order (drives extraction & insertion)."""
    return [r['key'] for r in Types().icon_races()]


# -- helpers ---------------------------------------------------------------

def _read(name: str) -> list:
    path = os.path.join(paths.DATA_DIR, name)
    rows = []
    with open(path, encoding='utf-8', newline='') as f:
        lines = (l for l in f if not l.lstrip().startswith('#'))
        for row in csv.DictReader(lines):
            row['code'] = int(row['code']) if row.get('code') else None
            row['icon'] = (row.get('icon') or '').strip()
            row['frame'] = int(row['frame']) if row.get('frame') else None
            rows.append(row)
    keys = rows[0].keys()
    assert 'code' in keys and 'key' in keys and 'en' in keys, path
    return rows


def _by_en(rows, en: str, fold: bool = False) -> dict:
    for r in rows:
        a, b = (r['en'], en)
        if fold:
            a, b = a.upper(), b.upper()
        if a == b:
            return r
    raise KeyError(en)


def _by_key(rows, key: str) -> dict:
    for r in rows:
        if r['key'] == key:
            return r
    raise KeyError(key)


def _by_code(rows, code: int) -> dict:
    for r in rows:
        if r['code'] == code:
            return r
    raise KeyError(code)


def _code(row: dict) -> int:
    if row['code'] is None:
        raise KeyError(f"{row['key']}: no packed-word code")
    return row['code']

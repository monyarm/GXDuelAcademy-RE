"""Monster-type registry access (src/data/types.json).

Single source for race/attribute/category/subtype codes and display
names — used by card stat packing/unpacking and icon extraction.
"""

import json

from gxda import paths


def load() -> dict:
    with open(paths.TYPES_JSON, encoding='utf-8') as f:
        return json.load(f)


def _index(entries, by):
    return {e[by]: e for e in entries if e['code'] is not None}


class Types:
    def __init__(self):
        self.data = load()
        self.races = self.data['races']
        self.special_races = self.data['special_races']

    def code_by_name(self, name: str) -> int:
        """Packed-word race code for a race/type display name."""
        for e in self.races + self.special_races:
            if e.get('en') == name and e['code'] is not None:
                return e['code']
        raise KeyError(name)

    def attr_code(self, name: str) -> int:
        up = name.upper()
        for e in self.data['attributes']:
            if e['en'].upper() == up:
                return e['code']
        raise KeyError(name)

    def category_code(self, name: str) -> int:
        for e in self.data['monster_categories']:
            if e['en'] == name:
                return e['code']
        raise KeyError(name)

    def subtype_code(self, name: str) -> int:
        for e in self.data['spelltrap_subtypes']:
            if e['en'] == name:
                return e['code']
        raise KeyError(name)

    def race_by_code(self, code: int) -> dict:
        for e in self.races + self.special_races:
            if e['code'] == code:
                return e
        raise KeyError(code)

    def attr_name(self, code: int) -> str:
        for e in self.data['attributes']:
            if e['code'] == code:
                return e['en']
        raise KeyError(code)

    def category_name(self, code: int) -> str:
        for e in self.data['monster_categories']:
            if e['code'] == code:
                return e['en']
        raise KeyError(code)

    def subtype_name(self, code: int) -> str:
        for e in self.data['spelltrap_subtypes']:
            if e['code'] == code:
                return e['en']
        raise KeyError(code)

    def st_code(self, key: str) -> int:
        """Race-field code for 'spell' / 'trap' from special_races."""
        for e in self.special_races:
            if e['key'] == key and e['code'] is not None:
                return e['code']
        raise KeyError(key)


def race_keys() -> list:
    """Icon/file keys in registry order (drives extraction & insertion)."""
    return [e['key'] for e in load()['races']]

#!/usr/bin/env python3
"""The archetype registry (src/data/archetypes.jsonc): card groups defined by a
name rule plus explicit includes/excludes; membership is derived from card.json.

    python3 tools/gxda/archetypes.py    list the members and the overlaps"""

import json
import os
import sys

if __name__ == '__main__':
    sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import card_tables, cards as _cards, jsonc, paths  # noqa: E402

REGISTRY = os.path.join(paths.DATA_DIR, 'archetypes.jsonc')


class Archetypes:
    def __init__(self, cards: list | None = None, registry: dict | None = None):
        self.cards = cards if cards is not None else _cards.load()
        reg = registry if registry is not None else jsonc.load_jsonc(REGISTRY)
        self._real = {c['ordinal'] for c in self.cards}
        _, self._back = card_tables._names()
        self._members = {k: self._resolve(k, a) for k, a in reg['archetypes'].items()}
        self._lists = {k: self._case_list(k, u) for k, u in reg.get('case_lists', {}).items()}

    def _ordinals(self, where: str, slugs: list) -> set:
        out = set()
        for s in slugs:
            try:
                out.add(card_tables._ordinal(self._back, s))
            except (KeyError, ValueError):
                raise ValueError(f'archetypes.jsonc: {where}: unknown card {s!r}') from None
        return out

    @staticmethod
    def _keys(where: str, entry: dict, allowed: set) -> None:
        if bad := entry.keys() - allowed:
            raise ValueError(f'archetypes.jsonc: {where}: unknown keys {sorted(bad)}')

    def _exclude(self, where: str, members: set, entry: dict) -> list:
        out = self._ordinals(where, entry.get('exclude', []))
        if out - members:
            raise ValueError(f'archetypes.jsonc: {where}: excluded cards are no members: {sorted(out - members)}')
        return sorted(members - out)

    def _resolve(self, key: str, a: dict) -> list:
        self._keys(key, a, {'name', 'include', 'exclude'})
        named = {c['ordinal'] for c in self.cards if a['name'] in c['name']}
        if not named:
            raise ValueError(f'archetypes.jsonc: {key}: no card name contains {a["name"]!r}')
        extra = self._ordinals(key, a.get('include', []))
        if extra & named:
            raise ValueError(f'archetypes.jsonc: {key}: included cards match by name already: {sorted(extra & named)}')
        return self._exclude(key, named | extra, a)

    def _case_list(self, key: str, u: dict) -> list:
        if 'cards' in u:
            self._keys(key, u, {'cards'})
            return sorted(self._ordinals(key, u['cards']))
        if 'same_name' in u:
            self._keys(key, u, {'same_name', 'exclude'})
            card, = self._ordinals(key, [u['same_name']])
            with open(card_tables.CUT_JSON, encoding='utf-8') as f:
                every = self.cards + json.load(f)
            group = next((c['same_name_group'] for c in every
                          if c['ordinal'] == card and 'same_name_group' in c), None)
            if group is None:
                raise ValueError(f'archetypes.jsonc: {key}: {u["same_name"]!r} has no same_name_group')
            return self._exclude(key, {c['ordinal'] for c in every if c.get('same_name_group') == group}, u)
        self._keys(key, u, {'archetype', 'exclude'})
        if u['archetype'] not in self._members:
            raise ValueError(f'archetypes.jsonc: {key}: unknown archetype {u["archetype"]!r}')
        return self._exclude(key, set(self._members[u['archetype']]), u)

    def keys(self) -> list:
        return list(self._members)

    def members(self, key: str) -> list:
        """Ordinals of all members, cut cards included."""
        return self._members[key]

    def real_members(self, key: str) -> list:
        """Ordinals of the members that are in the game."""
        return [o for o in self._members[key] if o in self._real]

    def case_lists(self) -> dict:
        """{case list key: ordinals}"""
        return self._lists


def main() -> int:
    a = Archetypes()
    name = {c['ordinal']: c['name'] for c in a.cards}
    of = {}
    for k in a.keys():
        print(f'{k} ({len(a.real_members(k))}): ' + ', '.join(name.get(o, f'ord_{o}') for o in a.members(k)))
        for o in a.members(k):
            of.setdefault(o, []).append(k)
    for o, ks in sorted(of.items()):
        if len(ks) > 1:
            print(f'overlap: {name.get(o, o)}: {", ".join(ks)}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

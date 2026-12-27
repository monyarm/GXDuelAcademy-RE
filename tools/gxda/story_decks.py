"""Decks a duel against a character uses (src/data/decks/story/*.ydk): the base decks, named after
their character (the game adds counter cards, staples and random monsters to them), and
the preset decks, named by "deck" in duels.json and used as they are.

A line is a passcode (or ORD:<ordinal>), one per copy; `#alt=<n>` gives the ROM's count instead.
A preset deck starts with `# gxda-story preset=<place>`, its place among the preset decks."""

import os
import re

from . import cards, paths, slug

DIR = os.path.join(paths.DECKS_DIR, 'story')


def read(name: str) -> list:
    """[ordinal, count] pairs of a deck."""
    path = os.path.join(DIR, name + '.ydk')
    assert os.path.exists(path), f'no deck {name} in {os.path.relpath(DIR, paths.ROOT)}'
    ordinals = cards.passcode_to_ordinal()
    pairs, open_run = [], False
    for line in open(path, encoding='utf-8'):
        if not line.strip() or line.startswith('#'):
            continue
        token, *rest = line.split()
        ordinal = int(token[4:]) if token.startswith('ORD:') else ordinals.get(token)
        assert ordinal is not None, f'{path}: unknown card {token}'
        if rest:
            assert rest[0].startswith('#alt='), f'{path}: {line.strip()}'
            pairs.append([ordinal, int(rest[0][5:])])
        elif open_run and pairs[-1][0] == ordinal:
            pairs[-1][1] += 1
        else:
            pairs.append([ordinal, 1])
        open_run = not rest
    return pairs


def presets() -> list:
    """Names of the preset decks in ROM order."""
    places = {}
    for f in sorted(os.listdir(DIR)):
        m = re.match(r'# gxda-story preset=(\d+)', open(os.path.join(DIR, f), encoding='utf-8').readline())
        if m:
            assert int(m[1]) not in places, f'{f} and {places[int(m[1])]}.ydk have the same place'
            places[int(m[1])] = f[:-4]
    return [places[p] for p in sorted(places)]


def base(characters: list) -> list:
    """The base deck's name per character: their slug, or None without such a deck (an empty deck)."""
    slugs = slug.unique_slugs([c.get('slug') or c.get('names', {}).get('en') or '' for c in characters], strip_escapes=True)
    decks = [s if os.path.exists(os.path.join(DIR, s + '.ydk')) else None for s in slugs]
    rest = {f[:-4] for f in os.listdir(DIR) if f.endswith('.ydk')} - set(decks) - set(presets())
    assert not rest, f'decks/story: no character is named after {sorted(rest)}, and they have no preset line'
    return decks


def label(name: str) -> str:
    return f'deck_story_{name}'

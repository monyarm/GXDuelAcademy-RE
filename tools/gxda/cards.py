"""Access to src/data/card.json (the curated card list)."""

import json

from gxda import paths


def load() -> list:
    with open(paths.CARD_JSON, encoding='utf-8') as f:
        cards = json.load(f)
    assert isinstance(cards, list), 'card.json must be a JSON array'
    return cards


def by_passcode(cards: list | None = None) -> dict:
    """{passcode -> card} index (passcodes are unique keys across tools)."""
    cards = cards if cards is not None else load()
    return {c['passcode']: c for c in cards}


def passcode_to_ordinal(cards: list | None = None) -> dict:
    return {c['passcode']: c['ordinal'] for c in
            (cards if cards is not None else load())}


def key_to_ordinal(key: str, pc_to_ord: dict) -> int:
    """`ORD:<n>` tokens bypass the passcode index (unshipped cards)."""
    if key.startswith('ORD:'):
        return int(key[4:])
    return pc_to_ord[key]


def ordinal_token(key: str, pc_to_ord: dict) -> int:
    """Like key_to_ordinal but asserts unknown non-ORD keys loudly."""
    o = pc_to_ord.get(key)
    if o is None:
        assert key.startswith('ORD:'), key
        o = int(key[4:])
    return o

#!/usr/bin/env python3
"""Generate the per-card rule tables (fusions.S, rituals.S, upkeep_costs.S,
card_stat_text.S, same_name_cards.S, related_cards.S, ...) from the card properties in
src/data/card.json and src/data/cut_cards.json; see tools/gxda/card_tables.py.
Writes cut_cards.json and adds the properties to card.json first when
cut_cards.json is missing (an older extraction)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, card_tables, cards, paths  # noqa: E402


def save(path: str, data) -> None:
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=1)
        f.write('\n')


def ensure() -> None:
    """Extract the properties into card.json + cut_cards.json if missing."""
    if os.path.exists(card_tables.CUT_JSON):
        return
    cs = cards.load()
    cut = card_tables.extract(cs)
    save(paths.CARD_JSON, cs)
    save(card_tables.CUT_JSON, cut)


def main() -> int:
    ensure()
    with open(card_tables.CUT_JSON, encoding='utf-8') as f:
        cut = json.load(f)
    for name, text in card_tables.emit(cards.load(), cut).items():
        asmout.write_file(paths.generated(name), text)
    return 0


if __name__ == '__main__':
    sys.exit(main())

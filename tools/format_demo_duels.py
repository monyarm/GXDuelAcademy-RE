#!/usr/bin/env python3
"""Generate demo_duels_strings.S (the lines' text, system_string.S pool order)
and demo_duels_tables.S (file 0x17D80C0..0x17D8364) from
src/data/demo_duels.json; record layouts in export_demo_duels.py.  Labels:
demo_<duel>_<table>, demo_<duel>_<table>_<k> per line record."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, regiondata, strtab  # noqa: E402
from gxda.events import enums  # noqa: E402

import export_demo_duels  # noqa: E402
from export_demo_duels import TABLES  # noqa: E402


def build(region: str) -> tuple:
    """(strings, tables)."""
    data = regiondata.load('demo_duels', export_demo_duels.extract, region)
    en = enums()
    card, who = en['card_ordinal'][1], en['character'][1]
    s, t = cdata.CData(), cdata.CData()
    for duel, table, kind, _ in TABLES:
        name = f'demo_{duel}_{table}'
        t.label(name)
        rows = data[duel][table]
        labels = strtab.emit_strings(s, f'{name}_text', [r['text'] for r in rows], region) if kind == 'lines' else []
        for k, r in enumerate(rows):
            if kind == 'setup':
                t.hwords16([card[r['card']], r['side'] | r['location'] << 1 | r['slot'] << 8])
                t.bytes([r['mode'], 0, 0, 0])
                continue
            cards = [card[c] for c in r.get('cards', [])] + [0, 0]
            t.label(f'{name}_{k}').bytes([who[r['speaker']], r.get('expression', 0)]).hwords16([0])
            t.expr_words([f'(u32){labels[k]}'], [labels[k]])
            t.hwords16(cards[:2])
    return s, t


def main() -> int:
    asmout.write_file(paths.generated('include/cdata/demo_duels_strings.inc'),
                      cdata.render_regions(lambda r: build(r)[0], 'format_demo_duels.py', include_header=False))
    asmout.write_file(paths.generated('c_src/demo_duels_tables.c'),
                      cdata.render_regions(lambda r: build(r)[1], 'format_demo_duels.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

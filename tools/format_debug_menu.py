#!/usr/bin/env python3
"""Generate the debug duel menu from src/data/debug_menu.json:
debug_menu_strings.S (duelist then category names, each in reverse
table order, 4-byte aligned, as the compiler pooled them) and
debug_menu_tables.S (the two pointer tables and the 516-byte story-duel
records, file 0x17F468C..0x17FD654)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, rom, textcodec  # noqa: E402

from export_debug_menu import OUT as JSON, RECORD  # noqa: E402


def strings_cdata(data: dict) -> cdata.CData:
    cd = cdata.CData().label('japanese_duelists')
    for group in ('duelists', 'categories'):
        names = data[group]
        labels = [f'debug_{group}_{i}' for i in range(len(names))]
        for i in reversed(range(len(names))):
            cd.balign(4).label(labels[i]).asciz_text(names[i]).balign(2)
    return cd


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    t = cdata.CData()
    for group in ('duelists', 'categories'):
        names = data[group]
        labels = [f'debug_{group}_{i}' for i in range(len(names))]
        t.label(f'debug_{group}_table').expr_words(
            [f'(u32){x}' for x in labels], labels)
    duels = data['story_duels']
    t.label('debug_story_duels')
    for i, title in enumerate(duels['titles']):
        text = textcodec.encode(title, terminator=True)
        assert len(text) <= RECORD - 2, title
        t.hwords16([duels['first_id'] + i]).bytes(text)
        t.space(RECORD - 2 - len(text))
    asmout.write_file(paths.generated('c_src/debug_menu_tables.c'),
                      t.render('format_debug_menu.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Generate the staff credits from src/data/credits.json:
credits_strings.S (every own string in roll order, the system string pool
order) and credits_tables.S (the block lists and roll tables, file
0x17F3880..0x17F3A1C)."""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, paths, regiondata, strtab  # noqa: E402

import export_credits  # noqa: E402


def build(region: str) -> tuple:
    """(strings, tables)."""
    data = regiondata.load('credits', export_credits.extract, region)
    s = cdata.CData()
    t = cdata.CData()
    count = 0

    def ptr_words(label, refs):
        exprs = ['0' if not r else f'(u32){r}' for r in refs] + ['0']
        t.label(label).expr_words(exprs, {r for r in refs if r})

    def block(lines, label):
        nonlocal count
        refs = []
        for line in lines:
            if line is None:
                refs.append('blank_string')
            else:
                refs += strtab.emit_strings(s, f'credits_line_{count}', [line], region)
                count += 1
        ptr_words(label, refs)

    block(data['opening'], 'credits_opening')
    for r, roll in enumerate(data['rolls']):
        names = [f'credits_roll{r}_block{b}' for b in range(len(roll))]
        for b, lines in enumerate(roll):
            block(lines, names[b])
        ptr_words(f'credits_roll{r}', names)
    return s, t


def main() -> int:
    asmout.write_file(paths.generated('include/cdata/credits_strings.inc'),
                      cdata.render_regions(lambda r: build(r)[0], 'format_credits.py', include_header=False))
    asmout.write_file(paths.generated('c_src/credits_tables.c'),
                      cdata.render_regions(lambda r: build(r)[1], 'format_credits.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

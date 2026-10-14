#!/usr/bin/env python3
"""Generate the staff credits from src/data/credits.json:
credits_strings.S (every own string in roll order, the system string pool
order) and credits_tables.S (the block lists and roll tables, file
0x17F3880..0x17F3A1C)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths, strtab  # noqa: E402

from export_credits import OUT as JSON  # noqa: E402


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    head = asmout.header('format_credits.py')
    s = asmout.Writer().raw(head)
    t = asmout.Writer().raw(head)
    count = 0

    def block(lines, label):
        nonlocal count
        refs = []
        for line in lines:
            if line is None:
                refs.append('blank_string')
            else:
                refs += strtab.emit_strings(s, f'credits_line_{count}', [line])
                count += 1
        t.label(label).words(refs + [0])

    block(data['opening'], 'credits_opening')
    for r, roll in enumerate(data['rolls']):
        names = [f'credits_roll{r}_block{b}' for b in range(len(roll))]
        for b, lines in enumerate(roll):
            block(lines, names[b])
        t.label(f'credits_roll{r}').words(names + [0])
    asmout.write_file(paths.generated('credits_strings.S'), s.text())
    asmout.write_file(paths.generated('credits_tables.S'), t.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

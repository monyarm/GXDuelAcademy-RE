#!/usr/bin/env python3
"""Extract src/data/text_pool.json (gitignored, ROM-derived; format in
gxda/textpool.py).  Never overwrites unless --force."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import events, strtab, textpool  # noqa: E402


def owners() -> dict:
    """id -> owner for ids whose text lives elsewhere."""
    out = {}
    spec = events.registry()
    for ev in events.decode():
        for imm, op, params in ev['commands']:
            for t, v in zip(events._types(spec.get((imm, op), {}), len(params)), params):
                if t == 'text' and 0 < v < textpool.COUNT:
                    out[v] = 'events'
    offs = textpool.offsets()
    for first, name in textpool.includes().items():
        n, i = len(textpool.include_labels(name)), first
        while n:
            out[i] = name
            i += 1
            if i >= textpool.COUNT or offs[i] != offs[i - 1]:
                n -= 1
    return out


def main() -> int:
    if os.path.exists(textpool.JSON) and '--force' not in sys.argv:
        return 0
    offs, own = textpool.offsets(), owners()
    out = []
    for i, o in enumerate(offs):
        if i and o == offs[i - 1]:
            out.append(None)
        elif i in own:
            out.append({'owner': own[i]})
        else:
            out.append(strtab.split_lines(textpool.rom_text(o)))
    with open(textpool.JSON, 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, indent=0)
        f.write('\n')
    print(f'Extracted {textpool.JSON}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

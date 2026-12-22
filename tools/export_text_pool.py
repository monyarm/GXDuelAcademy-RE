#!/usr/bin/env python3
"""Extract src/data/text_pool.json (US) or text_pool_jp.json (JP)
(gitignored, ROM-derived; format in gxda/textpool.py).  Never overwrites
unless --force."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import events, strtab, textpool  # noqa: E402


def owners(region: str = 'us') -> dict:
    """id -> owner for ids whose text lives elsewhere."""
    out = {}
    spec = events.registry()
    for ev in events.decode(region):
        for imm, op, params in ev['commands']:
            for t, v in zip(events._types(spec.get((imm, op), {}), len(params)), params):
                if t == 'text' and 0 < v < textpool.COUNT:
                    out[v] = 'events'
    offs, data = textpool.offsets(region), textpool.include_data(region)
    for first, name in textpool.includes().items():
        n, i = len(data[name].label_names()), first
        while n:
            out[i] = name
            i += 1
            if i >= textpool.COUNT or offs[i] != offs[i - 1]:
                n -= 1
    return out


def extract_region(region: str = 'us', force: bool = False) -> int:
    out_path = (textpool.JSON_JP if region == 'jp' else textpool.JSON)
    if os.path.exists(out_path) and not force:
        return 0
    offs, own = textpool.offsets(region), owners(region)
    out = []
    for i, o in enumerate(offs):
        if i and o == offs[i - 1]:
            out.append(None)
        elif i in own:
            out.append({'owner': own[i]})
        else:
            out.append(strtab.split_lines(textpool.rom_text(o, region)))
    with open(out_path, 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, indent=0)
        f.write('\n')
    print(f'Extracted {out_path}')
    return 0


def main() -> int:
    argv = sys.argv[1:]
    force = '--force' in argv
    region = 'us'
    if '--region' in argv:
        region = argv[argv.index('--region') + 1]
    return extract_region(region, force)


if __name__ == '__main__':
    sys.exit(main())

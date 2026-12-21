#!/usr/bin/env python3
"""Generate keyboard.S (file 0x1453978..0x1453D00) from
src/data/keyboard.json; page encoding rules in export_keyboard.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths  # noqa: E402

from export_keyboard import END, OUT as JSON  # noqa: E402


def page(cd: cdata.CData, label: str, keys: str) -> None:
    cd.label(label)
    if keys.isascii():
        cd.bytes(keys.encode('ascii'))
    else:
        cd.hwords16([int.from_bytes(k.encode('cp932'), 'big') for k in keys])
    cd.bytes(END)


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    cd = cdata.CData()
    for i, keys in enumerate(data['jp']):
        page(cd, f'keyboard_jp_{i}', keys)
    page(cd, 'keyboard_en', data['en'])
    out = paths.generated('c_src/keyboard.c')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(cd.render('format_keyboard.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

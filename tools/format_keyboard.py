#!/usr/bin/env python3
"""Generate keyboard.S (file 0x1453978..0x1453D00) from
src/data/keyboard.json; page encoding rules in export_keyboard.py."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths  # noqa: E402

from export_keyboard import END, OUT as JSON  # noqa: E402


def page(w, label: str, keys: str) -> None:
    w.label(label)
    if keys.isascii():
        w.bytes(keys.encode('ascii'))
    else:
        w.hwords([int.from_bytes(k.encode('cp932'), 'big') for k in keys])
    w.bytes(END)


def main() -> int:
    with open(JSON, encoding='utf-8') as f:
        data = json.load(f)
    w = asmout.Writer().raw(asmout.header('format_keyboard.py'))
    for i, keys in enumerate(data['jp']):
        page(w, f'keyboard_jp_{i}', keys)
    page(w, 'keyboard_en', data['en'])
    asmout.write_file(paths.generated('keyboard.S'), w.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

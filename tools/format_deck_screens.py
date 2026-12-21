#!/usr/bin/env python3
"""Generate tmp/generated/deck_screen_records.S from src/data/deck_screens.json.

Record layout (72 bytes): u8 flags, Shift-JIS name padded with zeros to 67
bytes (including the terminator), u32 Thumb handler pointer.
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, paths, textcodec  # noqa: E402

INPUT = os.path.join(paths.DATA_DIR, 'deck_screens.json')
RECORD_SIZE = 72
NAME_SIZE = 67


def _handler(expr: str) -> str:
    if expr == 'NULL':
        return 'NULL'
    return expr + '+1' if expr.startswith('F_') and expr[2:].isalnum() else expr


def records_cdata() -> cdata.CData:
    with open(INPUT, encoding='utf-8') as f:
        records = json.load(f)
    assert isinstance(records, list) and records, INPUT
    cd = cdata.CData().label('deck_screen_records')
    for rec in records:
        flags = int(rec['flags'])
        assert 0 <= flags <= 0xFF
        encoded = textcodec.encode(rec['name'], terminator=True)
        assert len(encoded) <= NAME_SIZE, rec['name']
        cd.bytes([flags])
        cd.bytes(encoded)
        cd.space(NAME_SIZE - len(encoded))
        handler = rec['handler']
        if handler == 'NULL':
            cd.expr_words(['0'])
        elif handler.startswith('F_') and handler[2:].isalnum():
            cd.expr_words([f'(u32){handler} + 1'], [handler])
        else:
            cd.expr_words([f'(u32){handler}'], [handler])
    return cd


def main() -> int:
    records_cdata()
    return 0


if __name__ == '__main__':
    sys.exit(main())

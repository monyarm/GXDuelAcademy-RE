#!/usr/bin/env python3
"""Extract the calendar into src/data/calendar.json (committed source data,
ROM-derived): {"months": {name: {"days": n}}, "weekdays": [name, ...]}.
Abbreviations are the first three letters in capitals; a month whose
abbreviation differs stores it as "short" (none do in the original).

ROM (file offsets): 0x17F3B34 month lengths (u16 per month), then pointer
tables months, months_short, weekdays, weekdays_short at 0x17F3B4C; the
strings sit in the system string pool.  Never overwrites an existing file
unless --force."""

import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, strtab  # noqa: E402

OUT = os.path.join(paths.DATA_DIR, 'calendar.json')
DAYS = 0x17F3B34
MONTHS, WEEKDAYS = 12, 7


def short(name: str) -> str:
    return name[:3].upper()


def _entries(names, shorts, extra=None):
    out = {}
    for i, (n, s) in enumerate(zip(names, shorts)):
        e = dict(extra[i]) if extra else {}
        if s != short(n):
            e['short'] = s
        out[n] = e
    return out


def extract() -> dict:
    days = struct.unpack(f'<{MONTHS}H', rom.read(DAYS, 2 * MONTHS))
    off = DAYS + 2 * MONTHS
    tables = []
    for n in (MONTHS, MONTHS, WEEKDAYS, WEEKDAYS):
        tables.append(strtab.read_table(off, n))
        off += 4 * n
    months, months_short, weekdays, weekdays_short = tables
    return {'months': _entries(months, months_short, [{'days': d} for d in days]),
            'weekdays': _weekdays(weekdays, weekdays_short)}


def _weekdays(names, shorts):
    for n, s in zip(names, shorts):
        assert s == short(n), f'weekday abbreviation {s!r} is not inferred from {n!r}'
    return names


def main() -> int:
    if os.path.exists(OUT) and '--force' not in sys.argv:
        return 0
    kept = {}
    if os.path.exists(OUT):
        with open(OUT, encoding='utf-8') as f:     # not in a ROM table
            kept = {k: v for k, v in json.load(f).items() if k == 'yearly_events'}
    with open(OUT, 'w', encoding='utf-8') as f:
        json.dump(extract() | kept, f, ensure_ascii=False, indent=2)
        f.write('\n')
    print(f'Extracted {OUT}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

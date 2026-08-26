#!/usr/bin/env python3
"""Extract the type-name registries from original.gba into src/data/*.csv
(gitignored): races.csv, attributes.csv, categories.csv,
spelltrap_subtypes.csv.

The name runs live inside the system-strings blob; each is a sequence of
null-terminated ASCII strings aligned to 2 bytes (the same layout
format_types.py reproduces).  Codes are positional: race/attribute
codes start at 1, category/subtype codes start at 0.  Icons exist for
the 20 monster races only (parallel tile/palette arrays, see
export_icons.py); Trap/Spell share the race code space without art.

Notes on quirks preserved from the ROM layout:
- The subtype run starts at code 1 ("Counter"); subtype 0 ("Normal")
  reuses the category-run string and is emitted by this tool as a
  documented extra row so stat packing can resolve it.
- The attribute run appears twice in the blob (a second copy follows
  the character bios); this pins the first, next to the race names.
"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from gxda import paths, rom  # noqa: E402

# File offsets of each name run (bus addresses are +0x08000000).
RUNS = {
    'races':      {'off': 0x146BC5A, 'count': 22},  # 20 races + Trap + Spell
    'categories': {'off': 0x146BC26, 'count': 4},   # run continues w/ ST names
    'attributes': {'off': 0x146BD36, 'count': 6},
    'subtypes':   {'off': 0x146BE28, 'count': 6},
}

RACE_ICON_COUNT = 20     # tiles/palettes exist for these races only


def key_of(en: str) -> str:
    return en.lower().replace(' ', '-')


def read_run(off: int, count: int) -> list:
    """Parse `count` null-terminated, 2-byte-aligned ASCII strings."""
    data = rom.read(off, 2048)
    out = []
    pos = 0
    for _ in range(count):
        end = data.index(b'\x00', pos)
        out.append(data[pos:end].decode('ascii'))
        pos = end + 1
        if pos % 2:
            assert data[pos - 1] == 0, 'expected alignment pad'
            pos += 1
    return out


def extract() -> dict:
    result = {}
    names = read_run(RUNS['races']['off'], RUNS['races']['count'])
    assert len(names) == 22, names
    rows = []
    for i, en in enumerate(names[:RACE_ICON_COUNT], start=1):
        key = key_of(en)
        rows.append({'code': i, 'key': key, 'en': en, 'icon': key})
    for i, en in enumerate(names[RACE_ICON_COUNT:], start=RACE_ICON_COUNT + 1):
        rows.append({'code': i, 'key': key_of(en), 'en': en, 'icon': ''})
    result['races'] = rows

    attrs = read_run(RUNS['attributes']['off'], RUNS['attributes']['count'])
    assert len(attrs) == 6, attrs
    result['attributes'] = [{'code': i, 'key': key_of(en), 'en': en}
                            for i, en in enumerate(attrs, start=1)]

    cats = read_run(RUNS['categories']['off'], RUNS['categories']['count'])
    assert len(cats) == 4, cats
    result['categories'] = [{'code': i, 'key': key_of(en), 'en': en}
                            for i, en in enumerate(cats)]

    subs = read_run(RUNS['subtypes']['off'], RUNS['subtypes']['count'])
    assert len(subs) == 6, subs
    rows = [{'code': 0, 'key': 'normal', 'en': 'Normal'}]
    rows += [{'code': i, 'key': key_of(en), 'en': en}
             for i, en in enumerate(subs, start=1)]
    result['spelltrap_subtypes'] = rows
    return result


def write_csv(path: str, header: list, rows: list) -> None:
    import csv as _csv
    with open(path, 'w', encoding='utf-8', newline='') as f:
        w = _csv.DictWriter(f, fieldnames=header, lineterminator='\n')
        w.writeheader()
        w.writerows(rows)


def main() -> int:
    data = extract()
    layouts = {
        'races.csv': (['code', 'key', 'en', 'icon'], data['races']),
        'attributes.csv': (['code', 'key', 'en'], data['attributes']),
        'categories.csv': (['code', 'key', 'en'], data['categories']),
        'spelltrap_subtypes.csv': (['code', 'key', 'en'],
                                   data['spelltrap_subtypes']),
    }
    os.makedirs(paths.DATA_DIR, exist_ok=True)
    for name, (header, rows) in layouts.items():
        path = os.path.join(paths.DATA_DIR, name)
        write_csv(path, header, rows)
        print(f'Extracted {len(rows)} rows -> {path}')
    # Document the one synthetic row.
    with open(os.path.join(paths.DATA_DIR, 'spelltrap_subtypes.csv'),
              'a', encoding='utf-8') as f:
        f.write('# code 0 (Normal) has no string in the ROM subtype run;\n'
                '# it reuses the category-run "Normal" string.\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())

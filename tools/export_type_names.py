#!/usr/bin/env python3
"""Extract the type-name registries from roms/us.gba into the committed
source CSVs in src/data/: races.csv, attributes.csv, categories.csv,
spelltrap_subtypes.csv, races_obsolete.csv.  This is an explicit reset tool
(`make export-types`) and refuses to overwrite existing CSVs unless --force
is passed.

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
    # Second type list after the character bios: attributes copy + ST +
    # a 22-slot race block using obsolete/alternate names (Spirit, Ocean,
    # Ancient, Vehicle, Flash) and omitting Zombie/Pyro/Beast. Consumer
    # unknown; see docs/RE/research/type_lists.md.
    'races2':     {'off': 0x146E0CE, 'count': 22},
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

    # Post-bios race block: cross-reference against the main race run to
    # tag each slot either with its standard race key or as obsolete.
    main_by_en = {r['en']: r['key'] for r in result['races']}
    block = read_run(RUNS['races2']['off'], RUNS['races2']['count'])
    assert len(block) == 22, block
    result['races_obsolete'] = [
        {'en': en, 'current_key': main_by_en.get(en, '')} for en in block]
    return result


def write_csv(path: str, header: list, rows: list) -> None:
    import csv as _csv
    if os.path.exists(path) and 'key' in header:    # keep what is not read from the ROM: the frames
        with open(path, encoding='utf-8', newline='') as f:
            old = list(_csv.DictReader(line for line in f if not line.startswith('#')))
        extra = [c for c in old[0] if c not in header]
        if extra:
            by_key = {r['key']: r for r in old}
            rows = [{**r, **{c: by_key.get(r['key'], {}).get(c, '') for c in extra}} for r in rows]
            rows += [r for r in old if not r['code']]
            header = header + extra
    with open(path, 'w', encoding='utf-8', newline='') as f:
        w = _csv.DictWriter(f, fieldnames=header, lineterminator='\n')
        w.writeheader()
        w.writerows(rows)


def main() -> int:
    force = '--force' in sys.argv
    names = ('races.csv', 'attributes.csv', 'categories.csv',
             'spelltrap_subtypes.csv', 'races_obsolete.csv')
    existing = [n for n in names
                if os.path.exists(os.path.join(paths.DATA_DIR, n))]
    if existing and not force:
        print('refusing to overwrite committed type CSVs (use --force): '
              + ', '.join(existing), file=sys.stderr)
        return 1
    data = extract()
    layouts = {
        'races.csv': (['code', 'key', 'en', 'icon'], data['races']),
        'attributes.csv': (['code', 'key', 'en'], data['attributes']),
        'categories.csv': (['code', 'key', 'en'], data['categories']),
        'spelltrap_subtypes.csv': (['code', 'key', 'en'],
                                   data['spelltrap_subtypes']),
        'races_obsolete.csv': (['en', 'current_key'], data['races_obsolete']),
    }
    os.makedirs(paths.DATA_DIR, exist_ok=True)
    for name, (header, rows) in layouts.items():
        path = os.path.join(paths.DATA_DIR, name)
        write_csv(path, header, rows)
        print(f'Extracted {len(rows)} rows -> {path}')
    with open(os.path.join(paths.DATA_DIR, 'races_obsolete.csv'),
              'a', encoding='utf-8') as f:
        f.write('# Post-bios type list (consumer unknown). current_key maps\n'
                '# to races.csv; blank = obsolete/alternate name.\n')
    # Document the one synthetic row.
    with open(os.path.join(paths.DATA_DIR, 'spelltrap_subtypes.csv'),
              'a', encoding='utf-8') as f:
        f.write('# code 0 (Normal) has no string in the ROM subtype run;\n'
                '# it reuses the category-run "Normal" string.\n')
    return 0


if __name__ == '__main__':
    sys.exit(main())

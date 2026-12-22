#!/usr/bin/env python3
"""Generate the text pool (text_pool.S at EVENT_DATA, file 0x13F6DF0) and
its offset table (text_offsets.S, file 0x14280B0) from the owners of each
id's text: src/data/events/*.evt (or events/jp/*.evt for REGION_JP),
the generated includes listed in src/data/text_pool.jsonc and
src/data/text_pool.json / text_pool_jp.json (gxda/textpool.py)."""

import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, events, paths, rom, strtab, textpool  # noqa: E402

import export_events  # noqa: E402
import export_text_pool  # noqa: E402


def event_texts(region: str = 'us') -> dict:
    spec, en, texts = events.registry(), events.enums(), {}
    for path in sorted(glob.glob(os.path.join(events.directory(region), '*.evt'))):
        with open(path, encoding='utf-8') as f:
            events.parse(f.read(), spec, en, path, texts)
    return texts


def build(region: str) -> cdata.CData:
    import format_characters
    import format_location_titles
    path = textpool.JSON_JP if region == 'jp' else textpool.JSON
    with open(path, encoding='utf-8') as f:
        pool = json.load(f)
    assert len(pool) == textpool.COUNT, f'{path}: {len(pool)} ids, expected {textpool.COUNT}'
    texts, incs = event_texts(region), textpool.includes()
    with open(os.path.join(paths.DATA_DIR, 'characters.json'), encoding='utf-8') as f:
        characters = json.load(f)
    builders = {
        'location_titles.S': lambda: format_location_titles.title_cdata(region),
        'roster_en_duel_replies.S': lambda: format_characters.duel_replies_cdata(characters, region)[0],
    }
    inc_data, inc_labels = {}, {}
    for owner in sorted(set(incs.values())):
        assert owner in builders, f'no C data builder for text pool include {owner}'
        cd = builders[owner]()
        inc_data[owner] = cd
        inc_labels[owner] = cd.label_names()
    master = cdata.CData().label('EVENT_DATA')
    labels = []
    current = None
    for i, entry in enumerate(pool):
        if entry is None:
            assert current, 'id 0 cannot repeat a previous string'
            if i in texts:
                assert texts[i] == texts.get(i - 1, texts[i]), f'text [{i}] must equal [{i - 1}] (same string)'
            labels.append(current)
            continue
        owner = entry.get('owner') if isinstance(entry, dict) else None
        if owner in incs.values():
            if i in incs and incs[i] == owner:
                master.append(inc_data[owner])
            current = inc_labels[owner].pop(0)
        else:
            if owner == 'events':
                assert i in texts, f'text [{i}] belongs to the events but no .evt uses it'
                text = texts[i]
            else:
                text = strtab.join_lines(entry)
            current = f'text_{i}'
            master.label(current).text(text, region)
        labels.append(current)
    for name, rest in inc_labels.items():
        assert not rest, f'{name}: {len(rest)} strings left over'
    offsets = [master.label_offset(lab) - master.label_offset('EVENT_DATA') for lab in labels]
    assert len(offsets) == textpool.COUNT
    return master.balign(16).label('ui_string_offsets_en').words32(offsets)


def main() -> int:
    """The base region's pool; `--region jp` writes JP's own source under regions/jp/."""
    region = sys.argv[sys.argv.index('--region') + 1] if '--region' in sys.argv else None
    out = os.path.join('regions', region) if region else ''
    region = region or rom.current_region()
    export_events.export_region(region)     # re-extract when missing
    export_text_pool.extract_region(region)
    asmout.write_file(paths.generated(os.path.join(out, 'c_src/data/rom/event_text.c')),
                      build(region).render('format_text_pool.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

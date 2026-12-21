#!/usr/bin/env python3
"""Generate the text pool (text_pool.S at EVENT_DATA, file 0x13F6DF0) and
its offset table (text_offsets.S, file 0x14280B0) from the owners of each
id's text: src/data/events/*.evt, the generated includes listed in
src/data/text_pool.jsonc and src/data/text_pool.json (gxda/textpool.py)."""

import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import cdata, events, paths, strtab, textpool  # noqa: E402

import export_events  # noqa: E402
import export_text_pool  # noqa: E402


def event_texts() -> dict:
    spec, en, texts = events.registry(), events.enums(), {}
    for path in sorted(glob.glob(os.path.join(events.DIR, '*.evt'))):
        with open(path, encoding='utf-8') as f:
            events.parse(f.read(), spec, en, path, texts)
    return texts


def main() -> int:
    export_events.main()                    # re-extract when missing
    export_text_pool.main()
    with open(textpool.JSON, encoding='utf-8') as f:
        pool = json.load(f)
    assert len(pool) == textpool.COUNT, f'{textpool.JSON}: {len(pool)} ids, expected {textpool.COUNT}'
    texts, incs = event_texts(), textpool.includes()
    import format_location_titles
    import format_characters
    with open(os.path.join(paths.DATA_DIR, 'characters.json'), encoding='utf-8') as f:
        characters = json.load(f)
    builders = {
        'location_titles.S': format_location_titles.title_cdata,
        'roster_en_duel_replies.S': lambda: format_characters.duel_replies_cdata(characters)[0],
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
        if entry is None:                   # same string as the previous id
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
            master.label(current).asciz_text(text).balign(2)
        labels.append(current)
    for name, rest in inc_labels.items():
        assert not rest, f'{name}: {len(rest)} strings left over'
    offsets = [master.label_offset(lab) - master.label_offset('EVENT_DATA') for lab in labels]
    assert len(offsets) == textpool.COUNT
    master.balign(16).label('ui_string_offsets_en').words32(offsets)
    out = paths.generated('c_src/data/rom/event_text.c')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(master.render('format_text_pool.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

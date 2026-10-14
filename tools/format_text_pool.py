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

from gxda import asmout, events, paths, strtab, textcodec, textpool  # noqa: E402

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
    inc_labels = {}                         # include name -> remaining labels
    label, current = [], None
    w = asmout.Writer().raw(asmout.header('format_text_pool.py')).label('EVENT_DATA')
    for i, entry in enumerate(pool):
        if entry is None:                   # same string as the previous id
            assert current, 'id 0 cannot repeat a previous string'
            if i in texts:
                assert texts[i] == texts.get(i - 1, texts[i]), f'text [{i}] must equal [{i - 1}] (same string)'
            label.append(current)
            continue
        owner = entry.get('owner') if isinstance(entry, dict) else None
        if owner in incs.values():
            if i in incs and incs[i] == owner:
                w.raw(f'    .include "{owner}"')
                inc_labels[owner] = textpool.include_labels(owner)
            current = inc_labels[owner].pop(0)
        else:
            if owner == 'events':
                assert i in texts, f'text [{i}] belongs to the events but no .evt uses it'
                text = texts[i]
            else:
                text = strtab.join_lines(entry)
            current = f'text_{i}'
            w.label(current).raw(f'    .asciz "{textcodec.gas_asciz(text)}"').raw('    .balign 2')
        label.append(current)
    for name, rest in inc_labels.items():
        assert not rest, f'{name}: {len(rest)} strings left over'
    asmout.write_file(paths.generated('text_pool.S'), w.text())
    t = asmout.Writer().raw(asmout.header('format_text_pool.py')).label('ui_string_offsets_en')
    t.words([f'{lab} - EVENT_DATA' for lab in label])
    asmout.write_file(paths.generated('text_offsets.S'), t.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""Generate the text pool (text_pool.S at EVENT_DATA, file 0x13F6DF0) and
its offset table (text_offsets.S, file 0x14280B0) from the owners of each
id's text: src/data/events/*.evt (JP: events/jp/*.txt),
the id runs listed in src/data/text_pool.jsonc and
src/data/text_pool.json / text_pool_jp.json (gxda/textpool.py)."""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, cdata, eventids, paths, rom, strtab, textpool  # noqa: E402

import format_string_header  # noqa: E402
import export_events  # noqa: E402
import export_text_pool  # noqa: E402


def texts_by_id(region: str) -> dict:
    path = textpool.JSON_JP if region == 'jp' else textpool.JSON
    with open(path, encoding='utf-8') as f:
        rest = json.load(f)
    if isinstance(rest, list):
        sys.exit(f'{path} and the .evt files are in an old format; export both again:\n'
                 f'  python3 tools/export_events.py --force --region {region}\n'
                 f'  python3 tools/export_text_pool.py --force --region {region}')
    texts = dict(eventids.build(region)[1])
    for i, text in rest.items():
        text = strtab.join_lines(text)
        assert int(i) not in texts, f'{path}: text {i} belongs to an event'
        texts[int(i)] = text
    return texts


def build(region: str) -> cdata.CData:
    pool, offsets = textpool.pool_cdata(texts_by_id(region), textpool.runs(region), region)
    return pool.balign(16).label('ui_string_offsets_en').words32(offsets)


def header(region: str) -> str:
    """strings/text_pool.h: the texts with a label of their own, for C."""
    texts = texts_by_id(region)
    return format_string_header.header('text_pool', [(name, json.dumps(texts[i], ensure_ascii=False)[1:-1])
                                                     for i, name in sorted(textpool.labels().items())])


def main() -> int:
    """The base region's pool; `--region jp` writes JP's own source under regions/jp/."""
    region = sys.argv[sys.argv.index('--region') + 1] if '--region' in sys.argv else None
    out = os.path.join('regions', region) if region else ''
    base = not region
    region = region or rom.current_region()
    export_events.export_region(region)     # re-extract when missing
    export_text_pool.extract_region(region)
    asmout.write_file(paths.generated(os.path.join(out, 'c_src/data/rom/event_text.c')),
                      build(region).render('format_text_pool.py'))
    if base:
        path = os.path.join(paths.GENERATED_INCLUDE_DIR, 'strings', 'text_pool.h')
        text = header(region)
        # rewritten only when it changes, so the C files that include it are not rebuilt
        if not os.path.exists(path) or open(path, encoding='utf-8').read() != text:
            asmout.write_file(path, text)
    return 0


if __name__ == '__main__':
    sys.exit(main())

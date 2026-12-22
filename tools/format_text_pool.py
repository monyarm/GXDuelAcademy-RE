#!/usr/bin/env python3
"""Generate the text pool (text_pool.S at EVENT_DATA, file 0x13F6DF0) and
its offset table (text_offsets.S, file 0x14280B0) from the owners of each
id's text: src/data/events/*.evt (or events/jp/*.evt for REGION_JP),
the id runs listed in src/data/text_pool.jsonc and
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
    path = textpool.JSON_JP if region == 'jp' else textpool.JSON
    with open(path, encoding='utf-8') as f:
        rest = json.load(f)
    if isinstance(rest, list):
        sys.exit(f'{path} and the .evt files are in an old format; export both again:\n'
                 f'  python3 tools/export_events.py --force --region {region}\n'
                 f'  python3 tools/export_text_pool.py --force --region {region}')
    texts = event_texts(region)
    for i, text in rest.items():
        text = strtab.join_lines(text)
        assert texts.setdefault(int(i), text) == text, f'{path}: text [{i}] differs from the events\' own'
    pool, offsets = textpool.pool_cdata(texts, textpool.runs(region), region)
    return pool.balign(16).label('ui_string_offsets_en').words32(offsets)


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

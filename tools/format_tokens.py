#!/usr/bin/env python3
"""Generate tokens.S (name pool, records, art table and art, file
0x10A0490..0x10B51C8) and token_thumbs.S (thumbnails + palettes,
0x10B51C8..0x10B8D48) from src/data/tokens.json and the token PNGs,
whose bins tools/pngtobin derives into tmp/gfx/cards/tokens/ and
tmp/gfx/card_thumbs/tokens/.  Layout: tools/gxda/tokens.py."""

import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import asmout, paths, textcodec, tokens, types  # noqa: E402

import export_tokens  # noqa: E402

PNGTOBIN = os.path.join(paths.ROOT, 'tools', 'pngtobin')
GFX = os.path.join(paths.ROOT, 'tmp', 'gfx')


def _bins(subdir: str, stem: str, colors: int) -> None:
    out = os.path.join(GFX, subdir, stem)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    subprocess.run([PNGTOBIN, os.path.join(paths.PNG_DIR, subdir, stem + '.png'), '8',
                    str(colors), out], cwd=paths.ROOT, check=True, stdout=subprocess.DEVNULL)


def main() -> int:
    export_tokens.extract(force=False)   # re-extract deleted images
    toks = tokens.load()
    t = types.Types()
    stems = [tokens.stem(k) for k in toks]
    head = asmout.header('format_tokens.py')
    w = asmout.Writer().raw(head).label('token_names')
    offsets, pos = [], 0
    for k in toks:
        offsets.append(pos)
        raw = textcodec.encode(k['name'], terminator=True)
        pos += len(raw) + len(raw) % 2
        w.raw(f'    .asciz "{textcodec.gas_asciz(k["name"])}"').raw('    .balign 2')
    w.label('token_records')
    for i, k in enumerate(toks):
        w.raw(f'    @ {k["name"] or k["ordinal"]}')
        w.hwords([k['ordinal'], offsets[i], offsets[i], i + 1])
        w.bytes([t.attr_code(k['attribute']), t.code_by_name(k['type'])])
        w.hwords([k['level'], k['atk'], k['def']])
    w.balign(4).label('token_pointer_table')
    w.words(['token_art_0'] + [f'token_art_{i}' for i in range(len(stems))])
    for i, s in enumerate(stems):
        _bins(tokens.ART_DIR, s, 64)
        w.label(f'token_art_{i}')
        w.raw(f'    .incbin "{tokens.ART_DIR}/{s}.gbapal"').raw(f'    .incbin "{tokens.ART_DIR}/{s}.8bpp"')
    asmout.write_file(paths.generated('tokens.S'), w.text())

    # unused JP data before the EN names
    j = asmout.Writer().raw(asmout.header('format_tokens.py')).label('token_names_jp')
    jp_offsets, pos = [], 0
    for k in toks:
        offs = []
        for text in (k['name_jp'], k.get('reading_jp', k['name_jp'])):
            raw = textcodec.encode_jp(text) + b'\0'
            raw += bytes(len(raw) % 2)
            offs.append(pos)
            pos += len(raw)
            j.bytes(raw)
        jp_offsets.append(offs)
    j.label('token_records_jp')
    for i, k in enumerate(toks):
        j.hwords([k['ordinal'], *jp_offsets[i], i + 1])
        j.bytes([t.attr_code(k['attribute']), t.code_by_name(k['type'])])
        j.hwords([k['level'], k['atk'], k['def']])
    j.hwords([len(toks)])                        # token count
    asmout.write_file(paths.generated('tokens_jp.S'), j.text())

    th = asmout.Writer().raw(head).label('token_thumbs')
    thumbs = ['_dummy'] + stems
    for s in thumbs:
        _bins(tokens.THUMB_DIR, s, 32)
        th.raw(f'    .incbin "{tokens.THUMB_DIR}/{s}.8bpp"')
    th.label('token_thumb_palettes')
    for s in thumbs:
        th.raw(f'    .incbin "{tokens.THUMB_DIR}/{s}.gbapal"')
    asmout.write_file(paths.generated('token_thumbs.S'), th.text())
    return 0


if __name__ == '__main__':
    sys.exit(main())

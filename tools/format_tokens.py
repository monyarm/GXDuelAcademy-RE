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

from gxda import asmout, cdata, paths, textcodec, tokens, types  # noqa: E402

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
    w = cdata.CData().label('token_names')
    offsets, pos = [], 0
    names = bytearray()
    for k in toks:
        offsets.append(pos)
        raw = textcodec.encode(k['name'], terminator=True)
        pad = len(raw) % 2
        names.extend(raw)
        names.extend(b'\0' * pad)
        pos += len(raw) + pad
    w.bytes(names)
    w.label('token_records')
    for i, k in enumerate(toks):
        w.hwords16([k['ordinal'], offsets[i], offsets[i], i + 1])
        w.bytes([t.attr_code(k['attribute']), t.code_by_name(k['type'])])
        w.hwords16([k['level'], k['atk'], k['def']])
    labels = ['token_art_0'] + [f'token_art_{i}' for i in range(len(stems))]
    w.balign(4).label('token_pointer_table').expr_words(
        [f'(u32){x}' for x in labels], labels)
    for i, s in enumerate(stems):
        _bins(tokens.ART_DIR, s, 64)
        with open(os.path.join(GFX, tokens.ART_DIR, f'{s}.gbapal'), 'rb') as f:
            pal = f.read()
        with open(os.path.join(GFX, tokens.ART_DIR, f'{s}.8bpp'), 'rb') as f:
            bmp = f.read()
        w.label(f'token_art_{i}').bytes(pal).bytes(bmp)
    asmout.write_file(paths.generated('c_src/tokens.c'),
                      w.render('format_tokens.py'))

    # unused JP data before the EN names
    j = cdata.CData().label('token_names_jp')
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
        j.hwords16([k['ordinal'], *jp_offsets[i], i + 1])
        j.bytes([t.attr_code(k['attribute']), t.code_by_name(k['type'])])
        j.hwords16([k['level'], k['atk'], k['def']])
    j.hwords16([len(toks)])                      # token count
    asmout.write_file(paths.generated('c_src/tokens_jp.c'), j.render('format_tokens.py'))

    th = cdata.CData().label('token_thumbs')
    thumbs = ['_dummy'] + stems
    for s in thumbs:
        _bins(tokens.THUMB_DIR, s, 32)
        with open(os.path.join(GFX, tokens.THUMB_DIR, f'{s}.8bpp'), 'rb') as f:
            th.bytes(f.read())
    th.label('token_thumb_palettes')
    for s in thumbs:
        with open(os.path.join(GFX, tokens.THUMB_DIR, f'{s}.gbapal'), 'rb') as f:
            th.bytes(f.read())
    asmout.write_file(paths.generated('c_src/token_thumbs.c'),
                      th.render('format_tokens.py'))
    return 0


if __name__ == '__main__':
    sys.exit(main())

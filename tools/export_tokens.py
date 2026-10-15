#!/usr/bin/env python3
"""Extract token cards: src/data/tokens.json (ordinal, name, attribute,
type, level, atk, def; layout in gxda/tokens.py) plus the art as
src/png/cards/tokens/<name>.png (80x80) and
src/png/card_thumbs/tokens/<name>.png (32x32, slot 0 = '_dummy'); an
unnamed token's files are ord_<ordinal>, all gitignored and ROM-derived.  Existing
files are kept unless --force; --verify re-renders and compares."""

import json
import os
import shutil
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import paths, rom, textcodec, tokens, types  # noqa: E402

BINTOPNG = os.path.join(paths.ROOT, 'tools', 'bintopng')


def extract_json() -> list:
    t = types.Types()
    out = []
    for k in range(tokens.COUNT):
        ordinal, name1, name2, art, attr, race, level, atk, df = struct.unpack(
            '<HHHHBBHHH', rom.read(tokens.RECORDS + k * tokens.RECORD, tokens.RECORD))
        assert name1 == name2 and art == k + 1, k
        raw = rom.read(tokens.NAMES + name1, 64)
        jp = struct.unpack('<HHHHBBHHH', rom.read(tokens.JP_RECORDS + k * tokens.RECORD, tokens.RECORD))
        assert (jp[0],) + jp[3:] == (ordinal, art, attr, race, level, atk, df), f'JP record {k} differs'
        def jp_text(off):
            data = rom.read(tokens.JP_NAMES + off, 64)
            return textcodec.decode_jp(data[:data.index(b'\0')])
        entry = {'ordinal': ordinal, 'name': textcodec.decode(raw[:raw.index(b'\0')]),
                 'name_jp': jp_text(jp[1]),
                 'attribute': t.attr_name(attr), 'type': t.race_by_code(race)['en'],
                 'level': level, 'atk': atk, 'def': df}
        if jp_text(jp[2]) != entry['name_jp']:
            entry['reading_jp'] = jp_text(jp[2])
        out.append(entry)
    return out


def _render(path: str, pal: bytes, bmp: bytes, width: int) -> None:
    base = path[:-4]
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(base + '.bin', 'wb') as f:
        f.write(bmp)
    with open(base + '.gbapal', 'wb') as f:
        f.write(pal)
    subprocess.run([BINTOPNG, base + ".bin", str(width), "8"], cwd=paths.ROOT, check=True,
                   stdout=subprocess.DEVNULL)
    os.unlink(base + '.bin')
    os.unlink(base + '.gbapal')


def images(toks: list, root: str):
    """(png path, palette, bitmap, width) for every art and thumbnail slot."""
    stems = [tokens.stem(t) for t in toks]
    for k, s in enumerate(stems):
        off = tokens.ART + k * (tokens.ART_PAL + tokens.ART_BMP)
        yield (os.path.join(root, tokens.ART_DIR, s + '.png'), rom.read(off, tokens.ART_PAL),
               rom.read(off + tokens.ART_PAL, tokens.ART_BMP), 80)
    for k, s in enumerate(['_dummy'] + stems):
        yield (os.path.join(root, tokens.THUMB_DIR, s + '.png'),
               rom.read(tokens.THUMB_PALS + k * tokens.THUMB_PAL, tokens.THUMB_PAL),
               rom.read(tokens.THUMBS + k * tokens.THUMB_BMP, tokens.THUMB_BMP), 32)


def extract(force: bool, root: str = paths.PNG_DIR) -> list:
    if force or not os.path.exists(tokens.JSON):
        with open(tokens.JSON, 'w', encoding='utf-8') as f:
            json.dump(extract_json(), f, ensure_ascii=False, indent=1)
            f.write('\n')
    toks = tokens.load()
    out = []
    for path, pal, bmp, w in images(toks, root):
        if force or not os.path.exists(path):
            _render(path, pal, bmp, w)
        out.append(path)
    return out


def verify() -> int:
    scratch = os.path.join(paths.ROOT, 'tmp', 'verify_tokens')
    shutil.rmtree(scratch, ignore_errors=True)
    bad = []
    for fresh in extract(True, scratch):
        rel = os.path.relpath(fresh, scratch)
        for ext in ('.png', '.bitcorr'):
            a, b = fresh[:-4] + ext, os.path.join(paths.PNG_DIR, rel)[:-4] + ext
            if os.path.exists(a) != os.path.exists(b) or (
                    os.path.exists(a) and open(a, 'rb').read() != open(b, 'rb').read()):
                bad.append(rel[:-4] + ext)
    print('\n'.join(bad) or 'verified: token art matches ROM')
    return 1 if bad else 0


def main() -> int:
    if '--verify' in sys.argv:
        return verify()
    extract('--force' in sys.argv)
    return 0


if __name__ == '__main__':
    sys.exit(main())

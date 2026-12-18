#!/usr/bin/env python3
"""Render graphics candidates for human review -> tmp/review/index.html.

Candidates are pointer targets inside still-raw ROM slices (scenes may
be reached through data tables; raw blobs need a code reference):
  - "scene": the target parses as a tiled scene (three counted sections,
    each count stored four times; see RE/research/card_pile_backgrounds.md).
    Rendered as the composed screen (map pairs applied) and as the raw
    tile sheet.
  - "raw": any other target in the graphics regions below.  Rendered as
    4bpp and 8bpp tile sheets with a grey ramp and, when a function that
    loads it also copies a ROM block into palette RAM (0x05000000..), as a
    4bpp sheet with each such palette.
The page has filters: kind, has palette, has index (screen map), status,
and a text search.
Verdicts go into src/data/gfx_review.jsonc (keyed by file offset); the
page shows any recorded verdict next to each candidate.

Usage: python3 tools/review_gfx.py [--only scene|raw] [--limit N]
"""

import base64
import glob
import html
import os
import re
import struct
import sys
import zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from gxda import jsonc, paths  # noqa: E402

GFX_REGIONS = [(0x10A0610, 0x11F24DC), (0x12515F4, 0x13F6DF0),
               (0x14C34D4, 0x14EDD78), (0x14EEF58, 0x1772E14),
               (0x5EF650, 0x7A8620)]
REVIEW_JSON = os.path.join(paths.DATA_DIR, 'gfx_review.jsonc')
OUT_DIR = os.path.join(paths.ROOT, 'tmp', 'review')
rom = open(paths.ROM_PATH, 'rb').read()


def u16(o):
    return rom[o] | rom[o + 1] << 8


def counted(o):
    x = u16(o)
    return x if u16(o + 2) == x == u16(o + 4) == u16(o + 6) else None


def scene(o):
    """(palette words, tile bytes, pairs, end) or None."""
    pal_n = counted(o)
    if pal_n is None or not 0 < pal_n <= 256:
        return None
    t = o + 8 + pal_n * 2
    tile_n = counted(t)
    if tile_n is None or not 0 < tile_n <= 1024:
        return None
    m = t + 8 + tile_n * 32
    pair_n = counted(m)
    if pair_n is None:
        return None
    pal = list(struct.unpack_from(f'<{pal_n}H', rom, o + 8))
    pairs = list(struct.iter_unpack('<2H', rom[m + 8:m + 8 + pair_n * 4]))
    return pal, rom[t + 8:t + 8 + tile_n * 32], pairs, m + 8 + pair_n * 4


def rgb(c):
    return ((c & 31) << 3, (c >> 5 & 31) << 3, (c >> 10 & 31) << 3)


def png_b64(w, h, px):
    """px: list of rows of (r,g,b) -> data URI (scaled x2 by the browser)."""
    raw = b''.join(b'\0' + bytes(v for p in row for v in p) for row in px)

    def chunk(t, d):
        return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d))
    data = (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(raw)) + chunk(b'IEND', b''))
    return 'data:image/png;base64,' + base64.b64encode(data).decode()


def tile4(tiles, wt, pal):
    n = len(tiles) // 32
    ht = -(-n // wt)
    px = [[(40, 0, 40)] * (wt * 8) for _ in range(ht * 8)]
    for t in range(n):
        for i in range(64):
            b = tiles[t * 32 + i // 2]
            v = b >> 4 if i & 1 else b & 15
            px[(t // wt) * 8 + i // 8][(t % wt) * 8 + i % 8] = pal(v)
    return png_b64(wt * 8, ht * 8, px)


def tile8(data, wt):
    n = len(data) // 64
    ht = -(-n // wt)
    px = [[(40, 0, 40)] * (wt * 8) for _ in range(ht * 8)]
    for t in range(n):
        for i in range(64):
            v = data[t * 64 + i]
            px[(t // wt) * 8 + i // 8][(t % wt) * 8 + i % 8] = (v, v, v)
    return png_b64(wt * 8, ht * 8, px)


def composed(pal, tiles, pairs):
    """Screen map as the reference decoder interprets it."""
    tile_n = len(tiles) // 32
    cells = {}
    for src, dst in pairs:
        st = src & 0x3F
        st -= 32 if st > 31 else 0
        cells[st | (src & 0xFF00) >> 3] = dst
    if not cells:
        return None
    rows = max(cells) // 32 + 1
    px = [[(40, 0, 40)] * 256 for _ in range(rows * 8)]
    for pos, dst in cells.items():
        ti, hf, vf, bank = dst & 0x3FF, dst >> 10 & 1, dst >> 11 & 1, dst >> 12
        if ti >= tile_n:
            continue
        for i in range(64):
            x, y = i % 8, i // 8
            b = tiles[ti * 32 + i // 2]
            v = b >> 4 if i & 1 else b & 15
            k = bank * 16 + v
            sx, sy = (7 - x if hf else x), (7 - y if vf else y)
            px[(pos // 32) * 8 + sy][(pos % 32) * 8 + sx] = rgb(pal[k]) if k < len(pal) else (255, 0, 255)
    return png_b64(256, rows * 8, px)


def raw_slices():
    out = []
    for p in [os.path.join(paths.ASM_DIR, 'main.S')] + glob.glob(os.path.join(paths.ASM_DIR, 'data', '**', '*.S'), recursive=True):
        for m in re.finditer(r'\.incbin "original\.gba",\s*([^,@\n]+),\s*([^@\n]+)', open(p).read()):
            a = int(eval(m.group(1)))
            out.append((a, a + int(eval(m.group(2)))))
    return sorted(out)


PAL_DEST = re.compile(r'=0x050[0-3][0-9A-F]{4}\b|movs\s+(r\d+),\s*#160\s*\n\s*lsl\s+\1,\s*\1,\s*#19')
ROM_LIT = re.compile(r'=0x(0[89][0-9A-F]{6})\b')


def function_palettes() -> dict:
    """function name -> ROM offsets it copies into palette RAM: the first
    ROM literal within a few lines after a palette-RAM destination."""
    out = {}
    for p in glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True):
        text = open(p).read()
        pals = []
        for m in PAL_DEST.finditer(text):
            lit = ROM_LIT.search(text, m.end(), m.end() + 200)
            if lit:
                off = int(lit.group(1), 16) - paths.ROM_BASE
                if off not in pals:
                    pals.append(off)
        if pals:
            out[os.path.basename(p)[:-2]] = pals
    return out


def targets():
    refs = {}
    for p in glob.glob(os.path.join(paths.FUNC_DIR, '**', '*.S'), recursive=True):
        for m in re.finditer(r'(?:=|\.word\s+)0x(0[89][0-9A-F]{6})\b', open(p).read()):
            refs.setdefault(int(m.group(1), 16) - paths.ROM_BASE, set()).add(os.path.basename(p)[:-2])
    for o in range(0, 0x17FD8D0, 4):
        v = struct.unpack_from('<I', rom, o)[0] - paths.ROM_BASE
        if 0 <= v < 0x2000000 and v % 2 == 0:
            refs.setdefault(v, set()).add(f'data@{o:07X}')
    return refs


def main() -> int:
    only = sys.argv[sys.argv.index('--only') + 1] if '--only' in sys.argv else None
    limit = int(sys.argv[sys.argv.index('--limit') + 1]) if '--limit' in sys.argv else 10 ** 9
    verdicts = jsonc.load_jsonc(REVIEW_JSON) if os.path.exists(REVIEW_JSON) else {}
    slices = raw_slices()
    refs = targets()
    fpals = function_palettes()
    cards = []
    for off in sorted(refs):
        sl = next(((a, b) for a, b in slices if a <= off < b), None)
        if not sl or not any(a <= off < b for a, b in GFX_REGIONS):
            continue
        who = sorted(refs[off])
        code_ref = any(not w.startswith('data@') for w in who)
        nxt = min([r for r in refs if off < r < sl[1]] + [sl[1]])
        sc = scene(off)
        if sc and sc[3] <= sl[1]:
            if only in (None, 'scene'):
                pal, tiles, pairs, end = sc
                imgs = [('composed', composed(pal, tiles, pairs)),
                        ('tiles', tile4(tiles, 16, lambda v: rgb(pal[v]) if v < len(pal) else (255, 0, 255)))]
                cards.append(('scene', off, end - off, who, imgs, f'{len(pal)} colors, {len(tiles) // 32} tiles, {len(pairs)} map pairs', True, True))
        elif code_ref and only in (None, 'raw'):   # data-only raw hits are mostly coincidental
            size = min(nxt - off, 0x8000)
            data = rom[off:off + size]
            pal_off = next((r for r in sorted(refs) if off < r < sl[1] and r - off >= size), None)
            imgs = [('4bpp grey', tile4(data, 16, lambda v: (v * 17,) * 3)),
                    ('8bpp grey', tile8(data, 16))]
            pals = [q for w in who for q in fpals.get(w, []) if q != off]
            for q in list(dict.fromkeys(pals))[:3]:
                words = struct.unpack_from('<16H', rom, q)
                imgs.append((f'4bpp, palette 0x{q:07X}',
                             tile4(data, 16, lambda v, words=words: rgb(words[v]) if v else (40, 0, 40))))
            cards.append(('raw', off, nxt - off, who, imgs, f'next target +0x{nxt - off:X}', bool(pals), False))
        if len(cards) >= limit:
            break
    # Every open review entry gets a card, even if it is not a candidate
    # (wrong region, no code reference, already partly extracted, ...).
    shown = {c[1] for c in cards}
    for key, v in verdicts.items():
        if key.startswith('_') or not isinstance(v, dict):
            continue
        off = int(key, 16)
        if off in shown or only == 'scene':
            continue
        sl = next(((a, b) for a, b in slices if a <= off < b), None)
        end = min([r for r in refs if off < r < (sl[1] if sl else off + 0x8000)] + [off + 0x8000])
        data = rom[off:off + min(end - off, 0x8000)]
        imgs = [('4bpp grey', tile4(data, 16, lambda v: (v * 17,) * 3)),
                ('8bpp grey', tile8(data, 16))]
        pals = [int(x, 16) for x in re.findall(r'palette (0x[0-9A-Fa-f]+)', v.get('note', ''))]
        pals += [q for w in refs.get(off, ()) for q in fpals.get(w, []) if q != off]
        for q in list(dict.fromkeys(pals))[:3]:
            words = struct.unpack_from('<16H', rom, q)
            imgs.append((f'4bpp, palette 0x{q:07X}',
                         tile4(data, 16, lambda v, words=words: rgb(words[v]) if v else (40, 0, 40))))
        cards.append(('raw', off, end - off, sorted(refs.get(off, ())), imgs,
                      'review entry' + ('' if sl else ' (not in a raw slice)'), bool(pals), False))
    os.makedirs(OUT_DIR, exist_ok=True)
    parts = ['<!doctype html><meta charset=utf-8><title>GFX review</title><style>'
             'body{font:13px sans-serif;background:#222;color:#ddd}'
             '.c{display:inline-block;vertical-align:top;margin:6px;padding:6px;background:#333;max-width:560px}'
             'img{image-rendering:pixelated;width:auto;height:auto;transform-origin:0 0;margin:2px;background:#000;max-width:540px}'
             '.v{color:#9f9}.k{color:#fc6}.bar{position:sticky;top:0;background:#111;padding:6px;z-index:1}'
             '.bar label{margin-right:12px}</style>',
             '<div class=bar>'
             '<label>kind <select id=kind><option value="">any</option><option>scene</option><option>raw</option></select></label>'
             '<label>palette <select id=pal><option value="">any</option><option value=1>found</option><option value=0>none</option></select></label>'
             '<label>index (screen map) <select id=idx><option value="">any</option><option value=1>yes</option><option value=0>no</option></select></label>'
             '<label>status <select id=st><option value="">any</option><option value="-">unreviewed</option>'
             + ''.join(f'<option>{x}</option>' for x in sorted({v.get("status", "") for k, v in verdicts.items() if isinstance(v, dict)} - {""}))
             + '</select></label>'
             '<label>search <input id=q placeholder="offset / function / note"></label>'
             '<span id=n></span></div>',
             f'<h2>{len(cards)} candidates</h2><p>Reply with the offset (bold) and what it is / what looks wrong.</p>']
    for kind, off, size, who, imgs, info, has_pal, has_idx in cards:
        v = verdicts.get(f'{off:07X}')
        status = v.get('status', '-') if isinstance(v, dict) else '-'
        search = html.escape(f'{off:07X} {" ".join(who)} {v or ""}'.lower())
        parts.append(f'<div class=c data-kind={kind} data-pal={int(has_pal)} data-idx={int(has_idx)} '
                     f'data-st="{html.escape(status)}" data-q="{search}">'
                     f'<b>{off:07X}</b> <span class=k>{kind}</span> {size} B, {html.escape(info)}<br>'
                     f'<small>{html.escape(", ".join(who[:4]))}</small>'
                     + (f'<div class=v>{html.escape(str(v))}</div>' if v else '')
                     + ''.join(f'<div>{t}<br><img src="{u}" style="zoom:2"></div>' for t, u in imgs if u)
                     + '</div>')
    parts.append('<script>'
                 'const f={kind:"kind",pal:"pal",idx:"idx",st:"st"};'
                 'function go(){let n=0;const q=document.getElementById("q").value.toLowerCase();'
                 'for(const c of document.querySelectorAll(".c")){let ok=true;'
                 'for(const[k,id]of Object.entries(f)){const v=document.getElementById(id).value;if(v&&c.dataset[k]!==v)ok=false}'
                 'if(q&&!c.dataset.q.includes(q))ok=false;c.style.display=ok?"":"none";n+=ok}'
                 'document.getElementById("n").textContent=n+" shown"}'
                 'for(const id of["kind","pal","idx","st","q"])document.getElementById(id).oninput=go;go()'
                 '</script>')
    path = os.path.join(OUT_DIR, 'index.html')
    open(path, 'w').write('\n'.join(parts))
    print(f'{len(cards)} candidates -> {path}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

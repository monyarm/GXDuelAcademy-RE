# GX Duel Academy RE

Reverse-engineering and binary-identical reconstruction of Yu-Gi-Oh! GX Duel Academy (GBA).

## Coverage

How much of the ROM is rebuilt from decoded sources rather than copied as raw bytes, and how many
code literals are named. Refreshed by `tools/coverage.py --readme README.md` on every commit (enable
the hook once with `make hooks`).

<!-- coverage:start -->
```text
ROM size : 33554432 bytes (32.00 MiB)
Decoded  : 29797970 bytes (88.805% of ROM)
Incbin'd : 3756462 bytes (11.195% of ROM) across 251 contiguous region(s)
Literals : 10203/35231 named (28.960%) in function pools/tables
  address-like: 5580/13552 named (41.175%)

Undecoded regions (top 10, largest first):
  bus range                   file range                          size     %rom
  0x092A45C8-0x093F6DF0 0x012A45C8-0x013F6DF0    1386536 B    4.13%
  0x08191970-0x081EE230 0x00191970-0x001EE230     379072 B    1.13%
  0x090BD7B8-0x09105B88 0x010BD7B8-0x01105B88     295888 B    0.88%
  0x0918E2D8-0x091D47A8 0x0118E2D8-0x011D47A8     287952 B    0.86%
  0x0973BE10-0x09772E14 0x0173BE10-0x01772E14     225284 B    0.67%
  0x094C34D4-0x094EDD78 0x014C34D4-0x014EDD78     174244 B    0.52%
  0x085E66C0-0x0860BA48 0x005E66C0-0x0060BA48     152456 B    0.45%
  0x090A053E-0x090B8D48 0x010A053E-0x010B8D48     100362 B    0.30%
  0x094F59D8-0x0950A0D8 0x014F59D8-0x0150A0D8      83712 B    0.25%
  0x0972950C-0x097368BC 0x0172950C-0x017368BC      54192 B    0.16%
```
<!-- coverage:end -->

## Building

Needs `arm-none-eabi-*` binutils/gcc, Python 3 and Nim (`trick`, `nimPNG`), plus your own
`original.gba` in the repo root. `make` (or `make verify`) extracts everything below from the ROM,
rebuilds `rebuilt.gba` and fails unless it is byte-identical to `original.gba`. See `AGENTS.md` for
the full toolchain notes.

## Editable formats

Data reproducible from the ROM is extracted on the first `make` into gitignored files (committed
files are hand-made registries and names). `make` never overwrites an extracted file, so edit it in
place; delete it (or run its exporter with `--force`) to get the vanilla version back.

Images are indexed PNGs. Some sit next to a `.bitcorr` file holding the top bit of every palette
color (a bit PNG cannot store), written only where the ROM sets it; keep it alongside the PNG.

| What | Where | Format | Edit with |
| --- | --- | --- | --- |
| Cards (names EN/JP, texts, stats) | `src/data/card.json` | JSON | text editor |
| Card types, attributes, categories | `src/data/*.csv` | CSV | spreadsheet / text editor |
| Shop, booster packs, shopkeepers | `src/data/shop.json` | JSON | text editor |
| Character names | `src/data/characters.json` | JSON | text editor |
| CPU decks | `src/data/decks/` | YDK, with `#` comment lines for what YDK cannot hold | any YDK deck editor (keep the comments) |
| AI card groups, Union partners | `src/data/ai_groups/`, `src/data/unions.json` | JSONC | text editor |
| Locations | `src/data/locations.jsonc` + `src/png/locations/` | JSONC + PNG (96x64, 8bpp) | text editor, image editor |
| Dialogue fonts | `src/data/font_codes.json` + `src/png/font/` | character list + 1bpp glyph sheet PNG (white on black) | text editor, image editor |
| Extra Shift-JIS glyphs | `src/data/sjis_ext.json` | JSON (`{{name}}` tokens in text) | text editor |
| Card art, card thumbnails | `src/png/cards/`, `src/png/card_thumbs/` | PNG (80x80 / 32x32, 8bpp) | image editor |
| Pack art, PDA call portraits | `src/png/packs/`, `src/png/duelists/` | PNG (8bpp) | image editor |
| Type and attribute icons | `src/png/icons/` | PNG (4bpp) | image editor |
| Tiled screens (menus, backgrounds, card frames, card rotation animations, explosion) | `src/png/ui/`, `src/png/fx/`, `src/png/card_rotation/` | composed PNG, palette index = bank x 16 + color, plus a JSON sidecar (screen map, trim, hidden tiles); animations as one animated PNG (APNG) | image editor (paint each 8x8 cell only with its own 16-color bank) |
| Shopkeepers (body + faces) | `src/png/shopkeepers/` | PNG + JSON sidecar | image editor |
| UI, sprite and effect tile sheets | `src/png/ui/`, `src/png/sprites/`, `src/png/fx/` | one 8bpp PNG per sheet; a sheet with several palettes is drawn once per palette, the copies stacked vertically (copy i in colors 16i..16i+15); edit all copies alike | image editor |
| Duel cut-ins, character dialog sprites | `src/png/cutins/`, `src/png/dialog_sprites/` | PNG (8bpp) + palette swatches; same darkFunction layouts as below | image editor, darkFunction Editor |
| Sprite animations | `src/png/ui/`, `src/png/sprites/`, `src/png/fx/`, `src/png/cutins/`, `src/png/dialog_sprites/`: `.sprites` + `.anim` | [darkFunction Editor](https://github.com/darkFunction/darkFunction-Editor) XML over the sheet PNG; piece names `c<col>_r<row>_<w>x<h>[_p<palette>]`, first animation `_frames` is the frame table, delays in game frames | darkFunction Editor |
| Sound effects (pre-archive PCM bank) | `src/audio/direct/` | WAV | audio editor |
| Music | `python3 tools/export_sound.py sf2` and `midi` → `src/audio/gxda.sf2`, `src/audio/music/song_NN.mid` | SoundFont of the game's samples + PSG voices; one MIDI per song (loop markers `loopStart`/`loopEnd`) | any SF2-capable player/DAW (export only) |
| Instrument samples | `python3 tools/export_sound.py samples` → `src/audio/samples/arc_NNN.wav` | WAV at each sample's real rate; an edited WAV replaces that sample in the build | audio editor |
| Code | `src/asm/func/*.S` | Thumb assembly, one file per function | text editor |

Preview helpers (not build inputs): `python3 tools/preview_sprites.py` renders every sprite
animation's frames to `tmp/review/sprites/` and animated PNGs of every animation to
`tmp/review/animations/`, and `python3 tools/review_gfx.py` builds the
graphics review gallery for still-raw data in `tmp/review/index.html`.

## Sources

- [Data Crystal](https://datacrystal.tcrf.net/) ROM maps, RAM maps, Notes, TBL, and related pages. Saved under `RE/PreviousGames/datacrystal/`.
- [PokéCommunity: Yu-Gi-Oh! Game Boy ROM Hacking](https://www.pokecommunity.com/threads/yu-gi-oh-game-boy-rom-hacking.527990/). Saved under `RE/PreviousGames/forums/`.
- [testyourmine/ygowct06](https://github.com/testyourmine/ygowct06), pinned commit `5d6ef0c60639fc20cdbb158c3db6da5b2364b42f`.
- [papielguapo/ygodm8](https://github.com/papielguapo/ygodm8), pinned commit `62b6d706ea04e225e308fc098be78269633249a0`.
- [coolstuffinc/yugiohgx-da](https://github.com/coolstuffinc/yugiohgx-da), pinned commit `4c594e5361d719b098fa842496aa2d0cfa66c23f`. Findings will be consulted and credited, not copied or redundantly re-derived.
- [coolstuffinc/yugiohgx-da wiki](https://github.com/coolstuffinc/yugiohgx-da/wiki), commit `e974a0387e081f83a1e63cf38416dc0fdf58ba0a`: RAM struct names (`const.inc`), ROM table labels and two function names used in `src/asm`.
- [ryosbsk/yugioh-card-search](https://github.com/ryosbsk/yugioh-card-search), pinned commit `b123ab42def46b723052966ea5d3dfaa53e16e29`.
- [YGOPRODeck card database API](https://db.ygoprodeck.com/api-guide/), downloaded card statistics keyed by official passcode; GX `src/data/card.json` remains authoritative for order.

Reference ROMs used locally for comparison are not linked or redistributed here; obtain them yourself and verify against the SHA-1 hashes in `RE/PreviousGames/SOURCES.md`.

Additional sources used during reverse engineering will be added here with URLs and relevant attribution.

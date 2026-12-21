# GX Duel Academy RE

Reverse-engineering and binary-identical reconstruction of Yu-Gi-Oh! GX Duel Academy (GBA).

## Coverage

How much of the ROM is rebuilt from decoded sources rather than copied as raw bytes, and how many
code literals are named. Refreshed by `tools/coverage.py --readme README.md` on every commit (enable
the hook once with `make hooks`).

<!-- coverage:start -->
```text
ROM size : 33554432 bytes (32.00 MiB)
Decoded  : 33554432 bytes (100.000% of ROM)
Incbin'd : 0 bytes (0.000% of ROM) across 0 contiguous region(s)
Raw data : 822 bytes of the decoded part are plain numbers in .byte/.hword/.word lines (format not decoded yet; largest: table_17D7466 154, table_17EDD8A 42, D_097D94A0 32, table_17D5F40 32, table_17D7178 32)
Literals : 26086/34435 named (75.754%) in function pools/tables
  placeholders: 3392 of the named are UnkRam_/unk_ field names awaiting review
  address-like: 21467/21467 named (100.000%)
Code in C: 849/3780 functions (22.460%), 44968/991680 bytes (4.535%) of the Thumb code
  stays asm: 27 library functions (800 bytes), 1 ARM-mode (368 bytes); largest asm: CountEffectCandidates 26092, F_08012460 13656, F_080CF798 8024, F_0800C090 6784, ProcessCardActions 6560
C literals: 0 raw address constants in 0 src/c files (want a gba.h name or a symbol)
Names    : functions 1269/3808 (33.325%) (rest F_<ADDR>), RAM 28/235 (11.915%) (rest UnkRam_<ADDR>), struct fields 125/1350 (9.259%) (rest unk_<off>), C arguments 222/773 (28.719%) (rest a<N>/arg<N>), C locals 836/1258 (66.455%) (rest v<N>/p<N>/temp_/var_)
```
<!-- coverage:end -->

## Building

Needs `arm-none-eabi-*` binutils/gcc, Python 3 and Nim (`trick`, `nimPNG`), plus your own
`original.gba` in the repo root. Semantic source data (cards, types, shop, decks, AI lists and
other game-logic tables) is committed. `make` (or `make verify`) extracts the remaining
ROM-derived assets (graphics, audio, dialogue/events, text-heavy datasets) from your `original.gba`,
rebuilds `rebuilt.gba` and fails unless it is byte-identical to `original.gba`. See `AGENTS.md` for
the full toolchain notes and `RE/research/data_policy.md` for the committed-vs-ROM-derived policy.

## Editable formats

Committed source data can be edited directly and is tracked in git. ROM-derived files are extracted
on the first `make` into gitignored files at their natural `src/` paths; `make` never overwrites an
existing extracted file, so edit it in place. Delete it (or run its exporter with `--force`) to get
the vanilla version back. Committed datasets have explicit reset targets (`make export-data` and
per-kind targets in `RE/research/data_policy.md`), which overwrite local edits with vanilla ROM
values. `make verify` remains the acceptance check for byte identity.

Images are indexed PNGs. Some sit next to a `.bitcorr` file holding the top bit of every palette
color (a bit PNG cannot store), written only where the ROM sets it; keep it alongside the PNG.

| What | Where | Format | Edit with |
| --- | --- | --- | --- |
| Cards (names EN/JP, texts, stats) | `src/data/card.json` (committed) | JSON | text editor |
| Card types, attributes, categories | `src/data/*.csv` (committed) | CSV | spreadsheet / text editor |
| Shop, booster packs, shopkeepers | `src/data/shop.json` (committed) | JSON | text editor |
| Character names | `src/data/characters.json` (committed) | JSON | text editor |
| CPU decks and starter decks | `src/data/decks/` (committed) | YDK, with `#` comment lines for what YDK cannot hold | any YDK deck editor (keep the comments) |
| AI card lists | `src/data/ai_groups/*.json` (committed) | JSON | text editor |
| Rule/config datasets (calendar, field grid/positions, lessons, tutorial, NPC schedules, ...) | `src/data/<name>.json` (committed; see policy inventory) | JSON | text editor |
| Locations | `src/data/locations.jsonc` + `src/png/locations/` | JSONC + PNG (96x64, 8bpp) | text editor, image editor |
| Dialogue fonts | `src/data/font_codes.json` (committed) + `src/png/font/` | character list + 1bpp glyph sheet PNG (white on black) | text editor, image editor |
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
- [papielguapo/ygodm8](https://github.com/papielguapo/ygodm8), pinned commit `62b6d706ea04e225e308fc098be78269633249a0` (the repository is gone; checked 2026-12-18).
- [coolstuffinc/yugiohgx-da](https://github.com/coolstuffinc/yugiohgx-da) (MIT), pinned commit `8f34b7d2584559b960ed1a571d43ae45b2d74e79`. Findings will be consulted and credited, not copied or redundantly re-derived.
- [coolstuffinc/yugiohgx-da wiki](https://github.com/coolstuffinc/yugiohgx-da/wiki), commit `e974a0387e081f83a1e63cf38416dc0fdf58ba0a`: RAM struct names (`const.inc`), ROM table labels and two function names used in `src/asm`.
- [ryosbsk/yugioh-card-search](https://github.com/ryosbsk/yugioh-card-search), pinned commit `b123ab42def46b723052966ea5d3dfaa53e16e29`.
- A [decompdecomp](https://github.com/n-delic/decompdecomp) project of this ROM (the maintainer's own earlier attempt, not published): 168 of its byte-matched C functions were imported into `src/c` with their names mapped to ours.
- [CosmicScribe64/eds-decomp](https://github.com/CosmicScribe64/eds-decomp) (MIT), pinned commit `857002acd7a2e3ce98afb2992fe9761144308c9a`: names of functions whose code nearly matches ours (masked comparison), converted to our naming style.
- [gbadev-org/libtonc](https://github.com/gbadev-org/libtonc) (MIT), pinned commit `a1db8cc580c7cab15b5b264c0ac67f733cc5edd7`: `src/include/gba/gba_bits.h` is its `tonc_memdef.h` with the macros renamed to GBATEK register names (`tools/gen_gba_bits.py`). Its license is in `COPYING/libtonc.txt`; files taken from other projects keep their own license.
- [GBATEK](https://problemkaputt.de/gbatek.htm): hardware register names, BIOS function names and their behaviour (facts only, no text copied).
- [YGOPRODeck card database API](https://db.ygoprodeck.com/api-guide/), downloaded card statistics keyed by official passcode; GX `src/data/card.json` remains authoritative for order.

Reference ROMs used locally for comparison are not linked or redistributed here; obtain them yourself and verify against the SHA-1 hashes in `RE/PreviousGames/SOURCES.md`.

## Legal notice

This is an unofficial reverse-engineering and decompilation project, not affiliated with or endorsed by Konami. This repository contains no game ROM, no compiled playable ROM, and no original audiovisual assets; you must supply your own legally obtained `original.gba` to build and verify. Rights in the original game, its characters, artwork, audio and text remain with their respective owners. The MIT license applies to this project's own code and tooling, not to original game content.

Additional sources used during reverse engineering will be added here with URLs and relevant attribution.

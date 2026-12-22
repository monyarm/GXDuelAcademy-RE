# Data Classification Policy: committed vs ROM-derived

Every build input in this repo is either **committed** (tracked source
data in git) or **ROM-derived** (extracted from the user's ROMs,
`roms/<region>.gba`, by a tool at build time, gitignored).  Both live at their natural
`src/data/` / `src/png/` / `src/audio/` paths, so generators and editors
see one layout regardless of provenance.

This is a hybrid policy, matching the decompilation community norm
(zeldaret OoT/MM/TWW, n64decomp SM64/MK64, open-goal jak-project,
devilutionX): reconstructed code and editable game-logic data are
committed, while original audiovisual assets, narrative text and event
scripts are not.  The goal is to let people build and mod the game logic
from this repository without turning it into a redistribution of the
commercial game.

## The rule

> **Commit semantic source data.** Card/shop/type registries, rule and
> configuration tables, decks, AI lists, event opcodes, string-free
> scripts, and the code itself are ordinary editable source files.
> **Keep original expression and media ROM-derived.** Graphics, audio,
> dialogue/event text, narrative text pools, and any data that embeds
> that text are extracted from the user's own ROM and are
> never committed.

Every extractor writes to its target's natural `src/` path.  Normal
builds extract only the ROM-derived files that are missing; they never
run the exporters for committed data.  `make verify` still rebuilds
`rebuilt_<region>.gba` for each ROM present and fails unless each is
byte-for-byte identical to it.

## Why

- **Legal / anti-piracy:** the repository contains no ROM, no compiled
  ROM, and no original artwork, audio, dialogue, or other expressive game
  content.  Anyone building or playing needs their own cartridge dump.
  The decompiled code, tooling and semantic data in this repo are our
  own work; the original game and its assets remain Konami's.  This
  project is not affiliated with or endorsed by Konami.
- **Modding:** card data, types, shop definitions, decks, AI lists and
  rule tables are editable source, so forks can add cards, types or
  mechanics without shipping original media.  New or edited media can
  be supplied by the fork (see below).
- **Correctness:** committed by hand or edited for a hack, the data may
  intentionally diverge from the ROM; `make verify` is expected to fail
  after a hack edit and is the gate for identity work.

## Fork overrides

Extraction only creates missing files and never overwrites existing ones
unless an explicit reset target or `--force` is used.  A fork can
therefore override an ignored ROM-derived file by tracking it directly
(`git add -f path`) or by adding new files at the normal `src/png/...`
or `src/data/...` paths; the vanilla extractor leaves existing overrides
alone.  Committed semantic files are ordinary tracked files.

## Resetting committed data to vanilla

Extractors remain available as explicit reset/verification tools; none
run on the normal build path:

| Command | Resets |
|---|---|
| `make export-data` | all committed data below, sequentially |
| `make export-types` | `src/data/*.csv` type registries |
| `make export-cards` | `src/data/card.json`, `cut_cards.json` |
| `make export-shop` | `src/data/shop.json`, `src/data/shop/*.json` |
| `make export-datasets` | committed small JSON datasets |
| `make export-ai-groups` | `src/data/ai_groups/*.json` |
| `make export-starter-decks` | `src/data/decks/starter/*.ydk` |
| `make export-tokens` | `src/data/tokens.json` plus token art |
| `make export-font` | `src/data/font_codes.json` plus font PNGs |
| `make export-sound-data` | `wave_shapes.json`, `pan_gains.json` |

`export_cards.py` and `export_shop.py` also keep their `--verify <ref>`
reference comparison modes.  `card.json`/`shop.json`/type exporters
refuse to overwrite existing committed files without `--force`.

## Generated (formula, not extracted)

- ROM tail padding, file `0x17FD8D0..0x2000000` (8,398,640 B): MSVC
  `rand()` seeded with 1 (`s = s*214013 + 2531011`, byte = `s >> 16`),
  Konami's mastering filler. `tools/build_region.py` appends it to the
  linked data; nothing is read from the ROM.
- Derived assembler bins (`.4bpp`/`.8bpp`/`.gbapal`) and generated `.S`
  outputs under `tmp/generated/` are build intermediates and never
  committed, as are `tmp/` and `rebuilt.gba`.

## Inventory

| Artifact | Class | Committed form | Generated at `src/...` path by |
|---|---|---|---|
| Card names/descriptions/passcodes/ordinals/stats | committed | `src/data/card.json` | `export_cards.py` (reset only) |
| Per-card rule tables (fusions, rituals, unions, AI bank, ...) | committed | `card.json` properties, `cut_cards.json` | `export_cards.py` / `format_card_tables.py` (reset only) |
| Booster-pack blob incl. pack names/descriptions, shopkeeper art offsets | committed | `src/data/shop/<pack>.json`, `src/data/shop.json` (shopkeepers) | `export_shop.py` (reset only) |
| Type registries (races/attributes/categories/subtypes) | committed | `src/data/*.csv` | `export_type_names.py` (reset only) |
| AI card lists | committed | `src/data/ai_groups/*.json` | `export_ai_groups.py` (reset only) |
| CPU decks / pools / story decks / starter decks | committed | `src/data/decks/**/*.ydk` | starter decks: `export_starter_decks.py` (reset only) |
| Token records | committed | `src/data/tokens.json` | `export_tokens.py` (records kept; art extracted) |
| Dialogue font code list | committed | `src/data/font_codes.json` | `export_font.py` (codes kept; PNGs extracted) |
| Sound wave shapes / pan gains | committed | `src/data/wave_shapes.json`, `pan_gains.json` | `format_sound_tables.py --export` (reset only) |
| Small rule/config JSON datasets (calendar, keyboard, field positions/grid/stamps, pda points/mails, island areas, lessons, student ranking, room menus, rank texts, sfx_direct, duels, deck_edit_boxes, npc_schedules, tutorial) | committed | `src/data/<name>.json` | `export_<name>.py` (reset only) |
| SJIS user-glyph table | committed | `src/data/sjis_ext.json` | — |
| Roster names/bios/quotes | committed | `src/data/characters.json` | — |
| Registries and metadata | committed | `src/data/*.jsonc` (locations, scenes, UI, screens, opcodes, flags, ...) | — |
| Text-bearing JSON datasets (credits, debug_menu, demo_duels, exam, help_texts) | ROM-derived | *(nothing)* | `src/data/<name>.json` ← `export_<name>.py`; JP beside another base region: `src/data/regions/jp/<name>.json` (credits, demo_duels, exam, help_texts; `gxda/regiondata.py`) |
| Event scripts (dialogue included) | ROM-derived | `src/data/event_ids.jsonc` (ids that do not follow from the files) | `src/data/events/*.evt` ← `export_events.py`; JP beside another base region: `src/data/events/jp/*.txt` |
| Text pool | ROM-derived | `src/data/text_pool.jsonc` (committed config) | `src/data/text_pool.json` ← `export_text_pool.py` |
| Shopkeeper art (body + face sheet, composed PNG + JSON) | ROM-derived | *(nothing)* | `src/png/shopkeepers/<key>.{png,json}` ← `export_shopkeepers.py` |
| Monster-type icons and icon sets (PNG; raw bins derived at build time) | ROM-derived | *(nothing)* | `src/png/icons/**` ← `export_icons.py` |
| Card artwork, 1201 slots incl. dummy 0 (PNG; raw bins derived at build time) | ROM-derived | *(nothing)* | `src/png/cards/<password>.png` ← `export_card_art.py` |
| Token art | ROM-derived | *(nothing)* | `src/png/cards/tokens/`, `src/png/card_thumbs/tokens/` ← `export_tokens.py` |
| Card thumbnails, 1201 slots (32x32 8bpp PNG) | ROM-derived | *(nothing)* | `src/png/card_thumbs/<password>.png` ← `export_card_art.py` |
| Booster-pack art, 49 slots incl. generic `_extra` (PNG) | ROM-derived | *(nothing)* | `src/png/packs/**` ← `export_card_packs.py` |
| Location thumbnails, 26 ids x 3 times-of-day (PNG) | ROM-derived | `src/data/locations.jsonc` (authored ordered hierarchy) | `src/png/locations/<Area> (<Location>) [<Period>].png` ← `export_locations.py` |
| Tiled scenes, 72 images (composed PNG / spritesheet + JSON) | ROM-derived | scene includes in `main.S`; `src/data/scene_tables.jsonc` (root tables, names) | `src/png/**` ← `export_scenes.py` |
| Dialogue glyph sheets | ROM-derived | *(nothing; codes above are committed)* | `src/png/font/font<h>.png` ← `export_font.py` |
| Duelist portraits, 29 ids x 5 variants (PNG) | ROM-derived | *(nothing; names from characters.json)* | `src/png/duelists/<slug>_v<k>.png` ← `export_duelists.py` |
| Sound archive MATRIX1, 172 blocks (decoded samples) | ROM-derived | *(nothing)* | `src/audio/samples/arc_NNN.wav` ← `export_sound.py` |
| Pre-archive PCM bank (37 samples) | ROM-derived | *(nothing)* | `src/audio/direct/direct_NN.wav` ← `export_sound.py` |
| Music | ROM-derived | *(nothing)* | `src/audio/music/song_NN.mid` ← `export_sound.py` |
| Location backgrounds, duel fields, exam UI, boot screens, island map, tile images, placed art | ROM-derived | committed `*.jsonc` configs | respective exporters |
| JP card name/desc pools | committed in `card.json` | `card.json` | `export_cards.py` (reset only) |

`characters.json` and the duelist/story/generic decks are ROM-derivable
(their exporter/derivation scripts prove it) but are committed by design:
they are semantic game data needed for editing and modding.

## Cross-checks

Extraction self-checks its model against the ROM (for example
`export_cards.py` round-trips semantic stats, `format_shop.py` asserts
its emitted pack blob equals the ROM blob, `export_tokens.py --verify`
and `export_sound.py` verify compare renders).  After `make verify`,
byte identity of the whole rebuilt ROM is the final check.

A mismatch in a reset/verify tool means the extraction model (offsets,
codecs, code tables) no longer explains the ROM — fix the model, never
paper over it.  After an intentional data edit (rom hack), `make verify`
is expected to fail; that is the signal, not a fault.

## Layout

- Committed source data sits at its normal `src/data/` paths and is
  tracked in git.
- ROM-derived files sit at their normal `src/data/`, `src/png/`,
  `src/audio/` paths, listed explicitly in `.gitignore`.
- `.baseline/` (git-ignored): frozen snapshots used by `make diff-generated`
  to prove tooling refactors regenerate identical content.

## Adding new data

When a region of the ROM becomes understood:

1. Decide whether it is semantic source data (committed in `src/data/...`)
   or original expression/media (ROM-derived, gitignored).
2. Write an `export_*.py` using `gxda.rom` for the vanilla reset path;
   wire committed data to formatters only (an explicit reset target, no
   default build prerequisite), and wire ROM-derived files behind a stamp
   rule like the other generators so missing files are extracted.
3. Add a self-check if a generator re-derives extracted data.
4. Record offsets/evidence in an `RE/research/*.md` note.

## Legal notice

This repository is an unofficial decompilation and reverse-engineering
project, not affiliated with or endorsed by Konami.  It ships no ROM,
no compiled playable ROM, and no original audiovisual assets.  You need
your own legally obtained copy of the game (`roms/us.gba`, `roms/eu.gba` or `roms/jp.gba`) to build and
verify.  Rights in the original game, its characters, artwork, audio and
text remain with their respective owners; the MIT license on our code
and tooling does not grant rights to that original content.

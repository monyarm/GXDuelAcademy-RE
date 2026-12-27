# Data file schemas

Committed authored data lives under `src/data/`.  `tools/validate_data.py` checks
the structural invariants and cross-file references listed here; run it directly
or through `tools/selftest.py`.

## `characters.json`

A list in character-id order.  Entry index `i` has explicit `"id": 5 + i`
(the ROM's first character id is 5).  Optional `"names"` holds:

- `"en"` — full English name
- `"short"` — short English name; absent means the full name is reused
- `"jp"` — Japanese name

Reserved slots may have only `"id"` and/or `"portrait"`.  Other fields
(`duel_accept`, `duel_decline`, `bio`, `bio_slot`, `duel_quotes`,
`portrait_variants`, `pda_icon`, `room_events`, and the `*_jp` reply variants)
remain per-character properties.

## `flags.jsonc`

An object with `description` and `flags`: records `{id, name?, description?}`
in id order.  A missing `name` marks an unused/free flag position; `id` is the
bit number in `SaveData.flags`.

## `locations.jsonc`

An object with:

- `locations`: explicit ordered records `{id, area, name, display}`; `id` is the
  ROM location id and `display` is `"<area> (<name>)"`
- `names_jp`: localized display names
- `room_frames`: frame name -> list of display names
- `extras`: additional named display strings (for example `zane_room`)

## `duels.json`

A list in duel-id order.  Each entry has explicit `"id"` and `"kind"`:
`normal`, `story`, `exam`, `pool`, or `same_as`, matching its fields
(`opponent`, `name`, `exam`, `pool`, `same_as`).  Optional properties and
generated case-list behavior are documented in `tools/gxda/duels.py`.

## `pda_mails.json`

A flat list of mail records `{character, expression, room, text}` (optional
`arrives`).  `arrives` is an object using any of `when`, `only_if`, `once`,
`event`, `room`, `dorm`, `between`, `after_first_year`; see
`tools/format_pda_mails.py` for the exact meanings.

## `npc_schedules.json`

An object `{"unused": [row, ...], "schedules": {key: row}}` where a row maps a
character name/number to a room name/number and `key` is
`"<state>/<weekday|sunday>/<period>/<variant>"` (state 0..3, variant 0..3).
`tools/format_npc_schedules.py` reads the rows in the period order from the
event enums.

## `misc/*.json`

Each file is rendered by `tools/format_data_file.py` and has:

- `domain`: must equal the file name stem
- `description`: short human-readable purpose
- `rom_consumer`: code or ROM area that uses/owns the bytes
- `entries`: ordered data entries (labels, text, numbers, regions, includes)

Reports from `tools/format_string_header.py` use the file name stem for the
generated `strings/<stem>.h` header, so renaming a misc file that owns `str_*`
labels or a `c_snippet` requires updating the matching C `#include` and linker
script object path.

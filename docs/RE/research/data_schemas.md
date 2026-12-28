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

## Event data

Event scripts themselves (`src/data/events/*.evt`) are ROM-derived; the committed files beside them
are authored and validated by `tools/validate_data.py`:

- `event_names.jsonc` — `{script number: name}` for named events.  Numbers are below
  `events.COUNT` (the script table size) and names are unique slugs; unnamed events keep their
  number as their file name.
- `event_labels.jsonc` — `{script number: label name}` used when exporting `.evt` files.  Keys are
  numbers, values are slugs; duplicate names are allowed because labels are local to an event.
- `event_ids.jsonc` — the original's numbering exceptions (`tools/gxda/eventids.py`):
  `first_text` (integer), `shared` and `next` (text id lists), `repeat` (`script`, `scripts`,
  `texts`, `times`), `cut` (`{event: [text ids]}`), `unreachable`
  (`{event or "none": [script numbers]}`), `numbers` (`{event: {place: script number}}`) and
  `texts` (`{script: {place: text id}}`).  New events need none of it.
- `event_opcodes.jsonc` — opcode registry: `enums` (value lists for the script params),
  `enum_extra` (extra names for built-in enums), `step` and `immediate` maps from opcode number to
  `{name, params?, rest?, note?}`, handler names and `position_x`.  Names are slugs, unique per map;
  param types are `int`, `num`, `text`, `script`, `len` or an enum name; a packed param's
  `[type, low_bit, bits(, stored_offset)]` fields must stay inside the 16-bit word.
- `src/data/events/lib.evt` — shared `scene` definitions (see `event_format.md`); its syntax is
  checked when `eventlib.library()` loads it.

Script numbers in `.evt` files (`event <name>:`/`event <number>:`) and branch labels need not be
listed in `event_ids.jsonc`; `export_events.py --ids` rewrites the exceptions from the ROMs.

# Location Thumbnails (map screen art)

## ROM layout (verified byte-level against `original.gba`)

Bus addresses (file offset = bus - 0x08000000):

- `0x09772E14` — root table, 6 words: `[bmp_morning, bmp_afternoon,
  bmp_night, pal_morning, pal_afternoon, pal_night]`. Each points at a
  26-entry pointer table (u32 per location id, 0..25).
- The six pointer tables sit back-to-back at `0x09772E2C..0x0977309C`
  (104 bytes each).
- Bitmap entries point at a 4-byte header followed by 6144 bytes of
  96x64 8bpp tiled data (12x8 grid of 8x8 tiles); the loader skips the
  header. Palette entries point directly at 128 bytes (64-color BGR555).
- Blobs are scattered with occasional padding; the region ends at
  `0x097D54A0` (last palette + 128).

## Loader / semantics

- Loader at Thumb `0x080ECD6C` (pool refs `0x080ECCD4/88`,
  `0x080ECE1C-28`): thumbnail id = halfword at `[0x03002E70+16]`;
  time-of-day variant = `(byte[0x0200384D] >> 4) & 3`
  (0=morning, 1=afternoon, 2=night; three tables each for bitmaps and
  palettes). Bitmap table = `[0x09772E20 + variant*4]` (i.e. root[3..5]);
  palette tables = root[0..2] at `0x09772E14`.
- Init at `0x080ECC54` copies two location ids from `[0x03002E70+28]`
  and `+30` (previous/next location) into the two transition panes.

## Location id -> name mapping (proven)

Thumb dispatcher at `0x080BB670`: `id-1` indexed jump table at
`0x080BB684` (ids 1..25, default returns null). Every handler returns a
constant area-title string from the location-titles block
(`tmp/generated/location_titles.S`, base `0x093F6FD0`):

- ids 1-8   -> "Duel Academy" (Front of School, Duel Arena, Test Room,
               Classroom, Gym, Shop, Principal's Office,
               Dr. Crowler's Room)
- ids 9-11  -> "Obelisk Blue - Boys' Dorm" (Front of Dorm, Lobby,
               Your Room)
- ids 12-14 -> "Obelisk Blue - Girls' Dorm" (Front of Dorm, Lobby,
               Your Room — id 14 art is a "Now Printing" placeholder)
- ids 15-17 -> "Ra Yellow Dorm" (Front of Dorm, Cafeteria, Your Room)
- ids 18-22 -> "Slifer Red Dorm" (Front of Dorm, Cafeteria, Your Room,
               Headmaster's Room, Jaden's Room)
- ids 23-25 -> "Ocean" (Next to Ocean), "Volcano" (Near Crater),
               "Harbor"

Id 0 is the academy main building ("Duel Academy" itself); the
dispatcher has no entry for it (returns null). Within each group the
sub-order follows the ordered groups and arrays in
`src/data/locations.jsonc`; this was
cross-checked visually for all six groups (mansion/lobby/bedroom
progressions, cafeteria tables, shore/crater/pier).

Canonical registry: `src/data/locations.jsonc` (flattened order = thumbnail id).
Extracted art: `tools/export_locations.py` ->
`src/png/locations/<Area> (<Location>) [<Period>].png` +
`.bitcorr`; generated `location_thumbs.S` reproduces root + tables +
blobs with original addresses preserved (blob headers/padding stay as
`original.gba` incbin slices).

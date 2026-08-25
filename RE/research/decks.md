# CPU Deck Data (character decks + generic pools)

Fully decoded and regenerable. Source data lives in `src/data/decks/`,
converted to `tmp/generated/decks.S` by `tools/format_decks.py` and spliced
into main.S over file range `0x17E1608..0x17EC6F0`. Exported from the ROM by
`tools/export_decks.py`.

## Two systems

### Character decks
- Pointer table at `0x17EC508`: **61 entries** x 8 B `{u32 struct_ptr;
  u32 script_ptr}`. Entry index == the deck id the game stores at save-RAM
  `0x03000040+0x20A` during duels; read by setup code at `0x5EB0/0x5F8A`
  (generic builder) and `0x60E6/0x60EC` (character builders `0x0807A490`,
  `0x0807A564`).
- Only **50 distinct structs**: one deck reused x6, one x3, four x2 (same
  deck bytes + different script blobs). Non-canonical ydk files carry a
  `# duplicate-of:` comment.

### Generic pools
- Table at `0x17E3AB8`: **100 entries** x 20 B `{u32 struct_ptr;
  u32 size; u32 tier(1..5); u32 unkA; u32 unkB}` — five tiers of 20 pools
  each (sizes rise within a tier: difficulty ordering). These are draw
  pools used for random "?" duelists; selection code not yet traced.

## Deck struct (24 bytes, both systems)
```
+00 u16 hw0        ; char: always equal to hw1 (8000 typical; 6000 entry58,
+02 u16 hw1        ;   4000 entry59). pool: often differs (e.g. 0x07D0/0x1388)
+04 u32 unk2       ; always 3600 (0xE10) in every deck/pool
+08 u32 cards_ptr  ; -> card records
+0C u32 count      ; number of 8-byte records
+10 u32 list2_ptr  ; mostly 0; sometimes ptr with count==0; entry14 has
+14 u32 list2_count;   count=1 (8-byte payload preserved verbatim in ydk)
```
hw0/hw1 look like DP-ish reward values but unconfirmed (see TODO).

## Card records (stride 8)
```
+0 u16 ordinal     ; dense Konami ordinal (card.json)
+2 u16 meta
     low byte  = AI group tag (per-deck grouping, NOT derivable from card
                 type; same card appears under different tags in different
                 decks). Stored as "#section <hex>" markers.
     high byte = undecoded per-record parameter; NOT a slot index (pools
                 show repeats/odd values). Stored verbatim as "#x=".
+4 u16 copies      ; almost always 1; exceptions kept via "#h2=N"
                   ; (21x 0, 7x 2, 10x 3 across all decks - rule unknown)
+6 u16 pad         ; always 0
```
Special meta value `0x0101` = terminator record (ordinal duplicates an
existing Machine card of the deck). Only 7 character decks have one,
mid-list; no generic pool does. Reproduced via `#terminator <passcode>`.

Tag observations: `0x16` groups are fusion monsters in character decks
(Gaia the Dragon Champion x5 sits under `0x19` instead), but generic pools
scatter fusions into `0x01`/`0x18`; other tags are AI-behaviour buckets
with no clean category mapping. All tag values fit in 5 bits
(0,1,10,11,20,21,22,24,25,26,27,30,31) -> likely indexes into an AI class
table (~13 of 32 used). The deck builder (`fcn.0807a560`) switches on
`(meta>>1)&0x7F` through a 16-case jump table.

## YDK file format (`src/data/decks/{characters,generic}/*.ydk`)
Standard YDK plus lossless `#` comments; simulators ignore unknown
comments and auto-assign fusion monsters, so these import cleanly:
```
# gxda-deck id=16            / # gxda-pool id=0
# rom-struct=... rom-cards=...   (placement hints: deck data interleaves
                                  with unregenerated regions)
# unk1=8000  # unk2=3600     (struct header words; pools: head_hw0/head_hw1)
# script=097E6460            (verbatim pointer word from char table)
# tier=/tsize=/ta=/tb=       (pool table words)
# duplicate-of: N            (char entries sharing a struct)
# list2: ptr=.. count=.. data=<hex>   (preserved verbatim, semantics TBD)
#main
#section <hex>               (AI group tag of following rows)
# <Card Name>                (human aid, ignored)
<passcode> #x=<hex> [#h2=N]
...
#terminator <passcode>       (only the 7 decks that have one)
```

## Build pipeline
- `make` regenerates `tmp/generated/decks.S` whenever any ydk changes.
- `tools/format_decks.py` places every block at its `rom-*` address inside
  the span and fills unclaimed gaps with `.incbin` slices; asserts total
  coverage of `0x17E1608..0x17EC6F0`.
- `make verify` is byte-exact against original.gba.

## Runtime notes
- Ordinal->number conversion `0x80DD72C`; insertion `add_card(flag, num)`
  = `0x800F9DC` (flag = meta bit 0, always 0 here).
- Invalid ordinal triggers literal `"This is unsupported card!![%4d].."`.
- Duelist records walked with stride 0x226 in setup code; deck id field
  `+0x20A`, flag byte `+0x226` bit 7.

## TODOs
- [ ] Trace the writer of save `0x03000040+0x20A` to build the
      character/year <-> deck-id map; rename ydk files afterwards.
- [ ] Decode `script_ptr` blobs (second half of char table entries).
- [ ] Meaning of `list2` (ptr-only cases too).
- [ ] Derivation rules to replace hardcoded values: terminator record,
      `#h2` exceptions, hw0/hw1 (+ their DP?), pool `unkA/unkB` (ASCII-ish
      'u','a' values seen), AI group tags.
- [ ] Confirm what the 5 tiers select on (school year vs difficulty).

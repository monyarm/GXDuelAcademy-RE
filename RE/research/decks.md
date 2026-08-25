# CPU Deck Data (story decks, duelist pools, generic pools)

Fully decoded and regenerable. Source data lives in `src/data/decks/`,
converted by `tools/format_decks.py` and spliced into main.S:
- `decks_story.S`: file range `0x17DFFA4..0x17E13D8` (story decks)
- `decks.S`: file range `0x17E1608..0x17EC6F0` (duelist + generic pools)
Plus event duel decks in `src/data/decks/story/event_*.ydk`.
Exported from the ROM by `tools/export_decks.py`.

## Three systems

### Story decks — `src/data/decks/story/<character>.ydk`
The actual named character decks.
- Pointer table at `0x17E12A0`: **26 entries** x 12 B `{u32 list_ptr;
  u32 pair_count; u32 zero}`.
- Pair lists at `0x17DFFA4..0x17E10DC`: `{u32 ordinal; u32 count}` pairs,
  ordinals unique within each deck.
- Identities established by matching against the GameFAQs
  "Character Deck List FAQ" (Tracy_Smith) via Wayback Machine — coverage
  87-100% for all but three decks. Table order: Jaden, Syrus, Chumley,
  Bastion, Alexis, Chazz, Zane, Crowler, Banner, Fontaine, Satyr, Jasmine,
  Mindy, Brier, Beaugard, Dmitri, Damon, Torrey, Blair(+dup), Gerard,
  Torrey(dup), unknown_22, unknown_23, Shadow Duelist, Beaugard(dup).
- Duplicates: [19]==[18] (Blair), [21]==[17]? (Torrey), [25]~[14]
  (Beaugard, near-identical goblin beatdown variants).
- These decks are NOT year-specific in ROM; the per-year differences the
  FAQ describes are consistent with runtime ban-list filtering instead
  (unverified).

### Extra named decks (outside the story table)
- `{ptr, count, zero}` descriptors at `0x17E1408/0x17E142C/0x17E1438`
  (12 B apart, first one preceded by zeros) -> pair lists at `0x17E10DC`
  (**Sheppard**, FAQ-verified), `0x17E1164` (**Pharoah**, FAQ-verified),
  `0x17E1224` (**Test Proctor**, FAQ-verified). Exported as
  `story/sheppard.ydk`, `story/pharoah.ydk`, `story/test_proctor.ydk`.
- Event duel decks inside the pre-union incbin: a run of {ordinal,count}
  pair lists at `0x17D7CEC..0x17D8054`, split by literal-pool pointers from
  setup code at file `0x57AC..0x5DF0`:
  - `0x17D7CEC..0x17D7DBC` = Ojama/D.D.-banish event deck (Ojama King,
    Ojama Delta Hurricane, D.D. Dynamite...) -> `event_ojama.ydk`
  - `0x17D7DBC..0x17D7E94` = **Yugi's deck** used by the Dmitri event,
    matches FAQ exactly (Dark Magician x3, Knights, Dark Paladin...) ->
    `event_yugi.ydk`
  - `0x17D7E94..0x17D8054` = Exodia + Destiny Board/Yata-Gorasu event deck
    -> `event_exodia_board.ydk`
  In-game triggers for these three are not yet traced (names are thematic).
- Still-unexplained pair data at `0x17DFF24..0x17DFFA4` (between the Thumb
  function-pointer array and the story lists).

### Duelist decks — `src/data/decks/duelist/<id>.ydk` (NOT characters!)
- Pointer table at `0x17EC508`: **61 entries** x 8 B `{u32 struct_ptr;
  u32 script_ptr}`; only 50 distinct structs (`# duplicate-of:`).
- Earlier assumed to be character decks; FAQ matching disproved it
  (best coverage ~47%). Mixed-theme candidate pools of 48-77 records;
  purpose TBD (rank-ladder / free-duel opponents?). Indexed at duel setup
  by save-RAM u16 `0x03000040+0x20A`.
- Struct (24 B): `{u16 hw0; u16 hw1; u32 unk2(=3600); u32 cards_ptr;
  u32 count; u32 list2_ptr; u32 list2_count}`. hw0==hw1 for duelists;
  pool structs often differ. One entry has list2 count=1, several have
  ptr-only list2s - all preserved verbatim via comments.

### Generic pools — `src/data/decks/generic/tier<N>_pool<NN>.ydk`
- Table at `0x17E3AB8`: **100 entries** x 20 B `{u32 struct_ptr;
  u32 size; u32 tier(1..5); u32 unkA; u32 unkB}` - five tiers x 20 pools,
  sizes rising within a tier. Random-duel draw pools; selector untraced.

## Card record formats
Story: `{u32 ordinal; u32 count}` pairs (count = copies).
Duelist/Generic (stride 8): `{u16 ordinal; u16 meta; u16 copies; u16 pad}`.
- meta low byte = AI group tag (per-deck grouping, not derivable from card
  type; stored as `#section <hex>` markers). Values fit in 5 bits
  (0,1,10,11,20,21,22,24,25,26,27,30,31) -> likely AI class indexes; the
  builder (`fcn.0807a560`) switches on `(meta>>1)&0x7F`, 16-case jump table.
- meta high byte = undecoded parameter, NOT a slot index (pools show
  repeats/odd values); stored verbatim as `#x=` per row.
- copies: almost always 1; exceptions kept via `#h2=N` (rule unknown).
- meta `0x0101` = terminator record (7 duelist decks only); reproduced via
  `#terminator <passcode>`. Tag `0x16` = fusion monsters in most char
  decks (exceptions exist).

## YDK format
Standard ydk plus lossless `#` comments (simulators ignore them):
headers carry ids/placement hints (`# rom-*`) and opaque words
(`unk1/unk2/script/tier/tsize/ta/tb/head_hw0/head_hw1/list2:`); rows are
`# <Card Name>` above each `<passcode>` line with optional `#x=`/`#h2=`
annotations. Story files repeat passcodes for copies.

## Runtime notes
- Ordinal->number conversion `0x80DD72C`; insertion `add_card(flag,num)`
  = `0x800F9DC`; invalid ordinal hits `"This is unsupported card!![%4d].."`.
- Deck id read from save `0x03000040+0x20A` by setup code at `0x5EB0/
  0x5F8A` (generic builder `0x0807A0AC`) and `0x60E6/0x60EC` (duelist
  builders `0x0807A490`, `0x0807A564`). Writer still untraced.
- The region before the story lists (`0x17DFED8..0x17DFFA4`) holds a Thumb
  function-pointer array followed by tag-style pair data of unknown purpose.

## TODOs
- [ ] Identify story decks 22/23; find Yugi-event/Pharoah/Sheppard/Test
      Proctor decks (pre-table pair data or code-driven?).
- [ ] Trace what selects the 61 duelist decks (writer of save+0x20A).
- [ ] Decode `script_ptr` blobs; decode `list2` meaning.
- [ ] Derivation rules to replace hardcoded values: terminator record,
      `#h2` exceptions, hw0/hw1, pool unkA/unkB, AI tags, tier selection.
- [ ] Confirm ban-list filtering is applied at runtime to these decks.

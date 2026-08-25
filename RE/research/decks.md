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

## Duelist script blobs (the decks.S gap blocks)
Every gap inside the regenerated span is script storage for the duelist
table's second pointer. All 61 entries' scripts fall into these blocks,
clustered by character group (entries 0-5, 6-11, 12-20, 21-24, 25-30,
31-42, 43-53, 54-56, 57-60); the remaining gap tail after the generic
pool table holds the first cluster plus reward-style {count,ordinal}
pairs.
Record format: 8 bytes `{u32 word0; u32 word1}` read as halfwords
`{op_hi, op_lo?, a, b}`. Recurring shapes:
- `0101 0002 <eventId>` headers introducing an event-keyed section
  (eventIds increment per story progression: 0x2710.., 0x2904..,
  0x4E84.., 0x52D0..)
- op `0007` rows with small args (most common) - likely AI hints
- assorted parameter rows (`0038/0055/005C/0060..`, sometimes larger
  immediates like 0x03E8)
Entries sharing a deck struct get different scripts -> they encode the
per-duel dialog/AI behaviour, not deck content. Full interpreter decode
would require tracing the consumers (setup code at file 0x5Exx-0x61xx).

## #h2 (copies) exceptions
h2!=1 occurs ONLY in the small AI-priority sections (tags 0x00, 0x01,
0x0a, 0x0b), never in the 0x18 body or fusion groups. Values 0 (21x),
2 (7x), 3 (10x) - consistent with conditional copy adjustment (school
year / ban-list state) evaluated by the builder's slot 0-15 jump table;
exact condition unconfirmed.

## Script blobs are now generated
Duelist ydk files carry `# rom-script=` plus a full `# sc` halfword dump
of each blob (bounded by the next script start).  tools/format_decks.py
emits them as labeled blocks (`deck_char_<id>_script`) and the duelist
table references those labels - no numeric pointers, and the former gap
incbins for script storage are gone (decks.S is down to ONE remaining
gap: the unexplained tail after the generic pool table,
`0x17E4288..0x17E4B08`).

## Story deck file naming
Story decks are stored in roster order (entry k = roster id k+5), so
tools/export_decks.py derives file names from `src/data/characters.json`
EN names positionally (slugified; duplicates get `_2`, slots without EN
names get `unnamed<index>`).  Roster slots without EN names:
27/28/29 = Psycho Torrey & Lackey A/B (JP names only, see
0x17F468C), 31 = 'dummy26' unused NPC slot, 39 = Pharaoh.

## AI card groups (`src/data/ai_groups/*.jsonc`, one file per group)
All groups parse as stride-8 records `{card; v; y; z}` where v/y/z are
usually OTHER CARD ORDINALS - i.e. each entry maps a card to a set of
related cards (authored order = AI priority; not sorted).  Files are
associative arrays of password -> array of passwords (zero columns
omitted); non-card rows (ordinal 0) are skipped and noted.  Known
groups: dragon_cannon_materials (contact-fusion materials),
magnet_pair (Valkyrion pieces), flip_pairs/recovery decks,
trap_responses (+_b), machine_checks.  NOT suitable for card.json
(values are per-card relations, not flags).

## Section tags decoded (partially)
The duelist builder's 16-way jump table switches on `tag >> 1` (16 AI
behavior classes; tag pairs {0,1},{10,11},{20,21},{22,23},{24,25},
{26,27},{30,31} share cases), with tag bit0 selecting one of two
counters in the default path.  Observed tags only use classes
{0,5,10,11,12,13,15}.  Full per-case behavior still needs tracing.

## Story ydk files no longer carry placement hints
Story pair-lists tile `0x17DFFA4..0x17E10DC` contiguously in id order,
so `# rom-list=` was dropped; tools/format_decks.py assigns addresses
sequentially and asserts the region end.  Duelist/generic files keep
their rom-* hints (interleaved layout).

## TODOs
- [ ] Identify story decks 22/23; find Yugi-event/Pharoah/Sheppard/Test
      Proctor decks (pre-table pair data or code-driven?).
- [ ] Trace what selects the 61 duelist decks (writer of save+0x20A).
- [ ] Full decode of the script blobs (see section above; structure known,
      semantics need interpreter tracing).
- [x] `list2` shape: 8-byte quads of small ids (0x47..0x83), NOT card
      refs; consumed record-by-record by `0x8021FE8(h0..h3)` in the
      duelist builder's second loop -> AI/tuning parameters. Exact
      field semantics still open. 7 pools + entry14 have non-empty
      list2; several more are ptr-with-count-0.
- [ ] Derivation rules to replace hardcoded values: terminator record,
      `#h2` exceptions, hw0/hw1, pool unkA/unkB, AI tags, tier selection.
- [ ] Confirm ban-list filtering is applied at runtime to these decks.

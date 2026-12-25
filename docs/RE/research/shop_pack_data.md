# Card Shop / Booster Pack Data - Reverse Engineering Notes

Last updated: 2026-08-24
Target: Yu-Gi-Oh! GX Duel Academy (`original.gba`, md5 `f62c47cbe08e1e3bcfcf9f1b84841a76`)

All addresses are **file offsets** unless marked as bus addresses (bus = file +
`0x08000000`). Ground truth for verification: Yugipedia booster-pack pages
(`Yu-Gi-Oh!_GX_Duel_Academy/Booster_Pack_List`, per-pack `(GX1-BP)` pages),
harvested via their MediaWiki API into `docs/RE/PreviousGames/yugipedia_packs.json`.

───────────────────────────────────────────────────────────
0. TL;DR ADDRESS MAP
───────────────────────────────────────────────────────────
| Content                        | File offset   | Bus address   |
|--------------------------------|---------------|---------------|
| CARD_NUMBER_TO_ID LUT          | `0x07A8624`   | `0x087A8624`  |
| Pack blob offset origin        | `0x17F0000`   | `0x097F0000`  |
| Pack card data (first record)  | `0x17F0DCC`   | `0x097F0DCC`  |
| Pack header table (48 × 16 B)  | `0x17F2844`   | `0x097F2844`  |
| Shop strings (names/dialogue)  | `0x14EDD78`   | `0x094EDD78`  |

All pack-record offsets are relative to the blob base `0x097F0000`; the first
pack's cards begin at offset 0x0DCC. Bytes between the base and 0x0DCC are
unrelated data. The LUT address came from the pinned yugiohgx-da repo registry
(`repos/yugiohgx-da/src/ygogxda/registry.py`, commit `4c594e5`); everything
else was located and verified independently in this session.

This data is now generated: `src/data/shop/*.json` holds per-pack prices,
quantities, unlock codes and rarity-tiered passcode lists; each pack's two
description strings are attributed to the shopkeepers who say them
(`descriptions.dorothy` = slot 0, `descriptions.sadie` = slot 1 —
user-verified against the game); slots whose ROM text is the literal
placeholder "No message" are omitted and re-substituted by
`tools/format_shop.py`. `tools/format_shop.py` emits `tmp/generated/pack_data.S`
(file range `0x17F0DCC..0x17F2B44`), and `tools/format_cards.py` emits the
LUT as `tmp/generated/card_ordinals.S`. `make verify` is byte-identical.

───────────────────────────────────────────────────────────
1. THE TWO ID SPACES
───────────────────────────────────────────────────────────
GX has two card ID spaces, bridged by a lookup table:

- **Card number** (dense 0..1200): the order of the name/description/stat
  tables. This is what `src/data/card.json` uses (0-based here; ROM tables are
  1-based with a dummy entry 0).
- **Ordinal**: a non-dense value space (~4007..6467 in practice).

    CARD_NUMBER_TO_ID @ file 0x07A8624: 1201 u16 LE entries.
    lut[n] = ordinal of card number n  (lut[0] = 0, dummy)

All pack data stores **ordinals**, not card numbers. To decode:
`internal_id = inverse_lut[ordinal] - 1` (0-based card.json index).
Max ordinal observed: 6467 ("Elemental Hero Shining Flare Wingman").

───────────────────────────────────────────────────────────
2. PACK HEADER TABLE (prices etc.)
───────────────────────────────────────────────────────────
File offset `0x17F2844` (immediately after the card data), 48 records,
16 bytes each, one per pack **in shop display order** (= order of
`src/data/shop/*.json` by `id`; Basic 1-A .. Spellcaster's Dance, then Dorothy's Gift):

    struct pack_header {
        u16 blob_offset;    // byte offset from 0x097F0000 to this pack's
                            // section directory
        u16 marker;         // always 0x097F
        u16 cards_per_pack; // cards drawn per purchase
        u16 price;          // cost in DP
        u16 restock_amount; // packs that come in when it is restocked
        u16 restock_interval_weeks; // it is restocked every so many weeks
        u16 sold_per_day;   // packs other students buy a day
        u16 zero;           // padding, always 0
    }

Verification against Yugipedia: **all 47 listed packs match exactly**
(price and cards-per-pack). Header 47 = Dorothy's Gift (1000 DP, 7 cards/pack).

`RestockPacks` (`src/c/shop/restockPacks.c`) runs once a day. Of each pack that is for sale it
takes `sold_per_day` off the stock (Theme packs only on Mondays, Expert packs and Dorothy's Gift
only on Saturdays). On Mondays a pack gets `restock_amount` more, up to 99, when
`(day / 7 + 1) % restock_interval_weeks` is its offset: 0, but 1, 2 and 3 for Expert II, III and IV, so
that one of the four Expert packs comes in each week. The offset is not in the header but in the
code; the JSON has it as `restock_week_offset`, and `format_enums.py` turns it into the cases of the
switch (`RESTOCK_WEEK_OFFSET_CASES` in `packs.h`).

Room for more packs: the code's pack counts are generated from the data, but the
per-pack RAM is not. The save bytes (`SaveData + 0x4C08`, 4 bytes apart) end at
the name-entry data at `0x4CC8`, so pack 48 would overwrite it; the shop cart
(`ShopState + 6`) and the card list counts (`PackOpening + 0x1740`) have 49
u16 entries, packs and "all packs"; the packs on sale are a 64-bit mask at
`ShopState + 0x68`.

What a pack is and when it is for sale is code too, generated from two more keys of its JSON
file. `kind` (`basic`, `collection`, `expert`, `theme`, `gift`; `RETURN_PACK_KIND`) picks the
rule of the whole kind: every Basic pack in June, every Collection pack up to rank 7, Dorothy's
Gift for owning 90% of all cards. `condition` holds the pack's own rule (`<KIND>_PACK_SALE_CASES`):
`"always"`, or an object of tests. One of the tests is enough; a test with a list of values needs
all of them, except `any_flag`:

| test | holds when |
|---|---|
| `flag` | the event flag (`flags.jsonc`) is set |
| `any_flag` | one of these flags is set |
| `puzzle` | the puzzle is solved |
| `duel_feat` | the player has done this in duels (`DUEL_FEAT_*`) |
| `rank_up_to` | the player's rank is this or better |
| `duels_won` | {character: wins against them} |
| `dueled` | the player has dueled this character |
| `owned_percent_of` | {pack: percent of its cards the player owns} |
| `fourth_week_of` | the week of the month's fourth Friday has begun |

`dueled` works for a pack of kind `theme`, `owned_percent_of` for `expert`, `fourth_week_of` for
`basic`: the functions of the other kinds lack the declarations these need.

───────────────────────────────────────────────────────────
3. PACK CARD DATA BLOB (membership + rarities)
───────────────────────────────────────────────────────────
Card data begins at file offset `0x17F0DCC` and ends at the header table.
Per pack, laid out back-to-back (pack N+1 starts immediately after pack N's
directory):

1. **Card list**: all of the pack's ordinals packed as u16 LE, rarity tiers
   concatenated in slot order.
2. **Alignment**: one zero hword if needed so the directory starts on a
   4-byte boundary.
3. **Section directory**: a FIXED array of five 8-byte slots, one per rarity
   tier in order Common, Rare, Super Rare, Ultra Rare, Secret Rare
   (verified against Yugipedia tier sizes, e.g. Basic 1-A = 26/8/3/1/2):

       struct section {
           u16 start_offset; // byte offset from 0x097F0000 to this
                             // section's first ordinal
           u16 marker;       // always 0x097F
           u16 count;        // number of ordinals in this section
           u16 zero;
       }

   Empty tiers are an all-zero slot. Dorothy's Gift has no card list but
   still gets a five-slot all-zero directory (`0x281C..0x2844`), which its
   header points at.

The `blob_offset` in each pack header points at its directory, so the whole
pack is reachable from the header alone.

Pack count sanity check: 12×40 (Basic) + 50 + 20 + 55 + 61 + 51 + 80 +
33+33 + 28+28 + 4×72 + 53 + 36 + 36 + 33+33 + 28+28 + 26 + 12 + 89 + 49 +
38 + 59 + 74 + 19 + 53 + 177 + 77 + 112 + 81 + 91 = 2347 ordinals stored;
Dorothy's Gift (1200 cards) is NOT stored (see §4).

Membership cross-check: every pack's decoded set matches its Yugipedia card
list (100% overlap on most packs; the handful of one-card deltas are exactly
the cards whose Yugipedia names have no ROM counterpart — Dragon Master
Knight, Stronghold the Moving Fortress, Warrior Lady of the Wasteland, Dryad —
plus ROM-name duplicates like the two "Luster Dragon" entries, disambiguated
by passcode: 662 = Luster Dragon #2 (2400 ATK), 779 = Luster Dragon (1900)).

Final proof: the generator reproduces file range `0x17F0DCC..0x17F2B44`
byte-for-byte from `src/data/shop/*.json` alone; `make verify` passes.

───────────────────────────────────────────────────────────
4. DOROTHY'S GIFT (special pack)
───────────────────────────────────────────────────────────
Header 47 exists (1000 DP, 7 cards/pack, sold_per_day 10, restock_amount 10) and
points at a five-slot all-zero directory at `0x281C` — no card list is
stored anywhere. Consistent with the game's description: it contains *every*
card, prioritizing ones the player doesn't own yet. It also contains cards
not obtainable anywhere else (e.g. Elemental Hero Shining Flare Wingman,
ordinal 6467).

───────────────────────────────────────────────────────────
5. OPEN QUESTIONS
───────────────────────────────────────────────────────────
- What the ordinal space itself means (see the note in
  `tools/format_cards.py::write_card_ordinals`).

───────────────────────────────────────────────────────────
6. WORLDWIDE EDITION ROSETTA STONE (how this was cracked)
───────────────────────────────────────────────────────────
Data Crystal's WE ROM Map lists six booster-pack starts (Blue-Eyes White
Dragon `0x835DCE`, Buster Blader `0x835E80`, Legendary Fisherman `0x836026`,
Masked Beast ~`0x8360F0`, Destiny Board `0x8361B6`). Key insight: those are
**file offsets, not bus addresses** (dumping them as bus addresses yields
code, which initially sent the search down a blind alley). At those offsets
the WE ROM stores flat u16 arrays of card IDs in arbitrary order, zero-padded
to capacity — establishing that Konami ships pack membership as plain u16 ID
arrays with sentinel/padding zeros, which motivated the successful GX scans.

WE/GX differences worth noting: WE stores raw dense IDs; GX stores ordinals
via the LUT and adds the rarity-section directory + central header table.

───────────────────────────────────────────────────────────
7. NEGATIVE RESULTS (don't retry these)
───────────────────────────────────────────────────────────
- GX pack membership is NOT stored as card-number u16/u32 arrays (any order:
  wiki/ascending/descending), nor as bitmaps over card numbers or display-sort
  positions, nor as {id, rarity} interleaved records, nor in display-order ID
  space.
- Prices are NOT a plain array anywhere in pack order; they live inside
  the interleaved pack headers (§2).
- The Data Crystal WE pack addresses are file offsets; treating them as bus
  addresses gives Thumb code.
- Regions around file 0x5EC000–0x5FF0000 and 0x1CA800 are CPU-duelist deck
  lists / AI data (repeating ~40-word runs interleaved with constants like
  0xE004/0xD303) — not shop data.
- The ascending u16 table at 0x5EC408+ (values 540..65418) is unrelated to
  packs (likely effect-script offsets).

───────────────────────────────────────────────────────────
8. SOURCES
───────────────────────────────────────────────────────────
- Yugipedia (yugipedia.com): Booster Pack List + per-pack (GX1-BP)/(SDD) pages
  (prices, cards/pack, rarity tiers, unlock text, full card lists). Fetched
  read-only via MediaWiki API; harvested copy at
  `docs/RE/PreviousGames/yugipedia_packs.json`.
- Data Crystal Worldwide Edition ROM Map (saved under
  `docs/RE/PreviousGames/datacrystal/Worldwide_Edition/`): initial WE pack offsets.
- yugiohgx-da repo (pinned): CARD_NUMBER_TO_ID LUT address + CARD_SHOP_INFO
  string range.

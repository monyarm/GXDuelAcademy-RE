# SJIS user-defined code survey

Status: static analysis complete; glyph identification pending emulator
verification. Last updated: 2026-08-26.

The GBA Shift-JIS user-defined ranges are lead bytes `0xF0–0xFC` (rows
not assigned by the JIS standard). GX Duel Academy uses lead bytes
`0xF0–0xF2` extensively — but **differently per text pool**, which
earlier notes conflated:

## 1. English card text: sparse custom glyphs

Pools (file offsets; bus = +0x08000000):

- names   `0xF25690..0xF2A690`, offset table `0xF2A690`
- descs   `0xF2B950..0xF58294`, offset table `0xF58294`

Encoding: printable ASCII plus exactly **5 distinct** user codes:

| Code    | Count | Context (evidence) |
|---------|-------|--------------------|
| `F0 AE` | 14    | Between alternative effects: "…following effects:[F0 AE]Select 1 card…" — separator/bullet between effect options. |
| `F0 80` | 1     | "…by 500 points.[F0 80]When this card is sent…" — same separator pattern. Glyph unknown (the earlier "α" report turned out to be F2 A4). |
| `F0 9D` | 2     | Between fusion materials: "@5"Bottom Dweller"@7[F0 9D]@5"Tongyo"@7" — likely "＋"/"+" glyph. |
| `F2 A4` | 1     | Name suffix: "Kuwagata [F2 A4]" (name + description) — **α, confirmed visually**. |
| `F0 F3` | 1     | Mid-sentence: "…when you[F0 F3] opponent Sets…" — likely "or" ligature. |

No other reconstructed text region (shop strings, system/UI strings,
exam text, debug strings, duelist names) contains any `F0–F2` bytes.

## 2. Japanese card names: fully custom glyph stream

Pools: name offset table `0xF59EBC` (1201 u32, dummy [0]) into base
`0xF5B180`, ending at `0xF61184`. These are the card **names** (card 1
decodes to ブルーアイズ・ホワイト・ドラゴン), not descriptions as an
earlier version of this note said.

Kana follow a linear layout (F1 81-CD hiragana, F1 D0-FF and F2 80-AC
katakana; F0 84 = ・, F0 8B = ー), implemented as
`gxda.textcodec.decode_jp`/`encode_jp` and extracted into `card.json`
`name_jp_sort`. The 883 remaining pairs (kanji, symbols) stay `\xNN` escapes
until identified.

**The JP names do not decode as Shift-JIS.** Card 1's
description is `f2 84 f2 99 f0 8b f1 d0 f1 d2 … 00 00` — every glyph is
an `F0–F2` pair. Measured over all 1201 entries: **178 distinct codes,
11089 occurrences**; strings are uniformly even-length glyph streams
terminated by `00 00`.

Interpretation: the JP engine renders text through a custom font index
carried in the SJIS user-defined range (~704 possible pairs at
`{F0,F1,F2}×{40..FC}`); 178 observed is plausible kanji/kana coverage
for 1200 card texts. This contradicts `card_effects.md`'s earlier claim
that "everything else decodes as normal SJIS" for this pool — corrected.

Open question: does a parallel JP *names* pool exist, and does any JP UI
text mix true SJIS with these codes? (Duelist names in
`src/asm/data/text/duelist_names.S` are genuine Shift-JIS, so at least
two text encodings coexist in the game.)

## 3. Implications for tooling

- `sjis_ext.json` (Task 5.2) names the five EN codes as symbolic tokens;
  unknown EN-side codes are a build error.
- The JP glyph stream needs its own decoder keyed to the font table
  before JP text can be extracted meaningfully. Out of scope until the
  font mapping is reversed; exporters must treat that pool as opaque.

## Verification checklist (emulator)

- [x] `F2 A4`: α after "Kuwagata" — confirmed.
- [ ] `F0 AE`: confirm bullet/separator rendering in a multi-effect card.
- [ ] `F0 80`: identify glyph (separator context; not α).
- [ ] `F0 9D`: confirm "＋" rendering in Bottom Dweller fusion text.
- [ ] `F0 F3`: confirm "or" rendering in "when you or your opponent…".

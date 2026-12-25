# Written Exam Data Structure (main.S)

## Scope

- Source analyzed: `src/asm/main.S` exam block from `Dummy Examination` down to `L_0814345A3`.
- Parsed record count: **170** candidate records.
- Your note is correct: these IDs are **not** `card.json` passcodes. They are a separate token-ID space used by the exam system.

## Confirmed Repeating Record Format (28 bytes)

All exam entries are stored in fixed 28-byte records starting with `0x31` and a type byte.

```text
offset  size  name
0x00    u8    magic = 0x31
0x01    u8    type  = 0x21 / 0x22 / 0x23 / 0x12
0x02    u16   p1   (placeholder token id, often %1)
0x04    u16   p2   (placeholder token id, often %2)
0x06    u16   p3   (placeholder token id, often %3)
0x08    u16   p4   (rare/usually zero in this block)
0x0A    u16   a1   (answer token id #1 for id-based variants)
0x0C    u16   a2   (answer token id #2 for id-based variants)
0x0E    u16   a3   (answer token id #3 for id-based variants)
0x10    u16   unk0 (usually 0x0000)
0x12    u16   size_or_tag (usually 0x001c for 28-byte records, 0x0000 in 0x12 block)
0x14    u16   o1   (answer string offset #1 for string-based variants)
0x16    u16   o2   (answer string offset #2 for string-based variants)
0x18    u16   o3   (answer string offset #3 for string-based variants)
0x1A    u16   unk1 (usually 0x0000)
```

## Type Behavior (Observed)

- `0x22`: ID-based answers. `a1/a2/a3` are non-zero token IDs. `o1/o2/o3` are usually zero.
- `0x21` and `0x23`: string-answer variants. `a1/a2/a3` are usually zero and `o1/o2/o3` are populated (offsets into nearby packed text).
- `0x12`: compact multi-record variant seen in one dense block; same 28-byte shape but with `size_or_tag=0x0000` and no string offsets.

## Ordering / Correct Answer Hypothesis

Observed behavior strongly supports your hypothesis: **the first listed answer in the record is the canonical correct answer**, and UI order is randomized at runtime.

- `At least how many cards must you have in your Graveyard to activate "%1"?`: first option is `15 cards` in source and matches your key.
- `You activate "%1" when you have 3 monsters on your field.  How much does the equipped monster's DEF increase?`: first option is `2400` and matches your key.
- `Due to the effect of "%1", which effect activates if you roll a 1?`: first option text corresponds to the correct outcome in your key.
- `You activate "%1" when you have 2 Spell/Trap Cards Set on your field.  How much does the equipped monster's ATK increase?`: first option is `1500` and matches your key.

## About the `^0xxx` Bytes (`0x5E 0x30 ...`)

- Repeated markers like `^004`, `^016`, `^021`, etc. appear between back-to-back records.
- These are text-control tokens in the same packed block and likely delimit/annotate answer-string sub-blocks for string-answer questions.
- They are not part of the 28-byte record itself.

## Likely Card/Token IDs Used by Written Exam

The table below is the token-ID space directly referenced by exam records (not passcodes).

Notes:

- `first_seen_question` is heuristic (nearest preceding `.asciz` while parsing the packed block) and can be imperfect where records are tightly packed.
- Even when the question text is imperfectly attached, the token IDs themselves and their positions (`p1..p4`, `a1..a3`) are still extracted directly from record bytes.

| token_id_hex | token_id_dec | count | first_seen_role | first_seen_question                                                                        |
| ------------ | -----------: | ----: | --------------- | ------------------------------------------------------------------------------------------ |
| 0x0FB5       |         4021 |     5 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x0FBC       |         4028 |     5 | a2              | Which monster can be equipped with "%1"?                                                   |
| 0x18C8       |         6344 |     5 | p1              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x1281       |         4737 |     4 | p1              | What do you need to Ritual Summon "%1"?                                                    |
| 0x0FCB       |         4043 |     4 | p1              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x0FD6       |         4054 |     4 | p1              | Due to the effect of "%1", which monster can you add to your hand?                         |
| 0x114F       |         4431 |     4 | a3              | Due to the effect of "%1", which monster can you add to your hand?                         |
| 0x0FC9       |         4041 |     4 | a1              | Due to the effect of "%1", which monster can you Special Summon from your hand/Deck/Gravey |
| 0x1034       |         4148 |     4 | p2              | When adding ATK and DEF together, which monster has the greatest total?                    |
| 0x1063       |         4195 |     4 | a3              | Your opponent has 2 cards in his hand. You have "%1", "%2" and "%3" in your hand. Which    |
| 0x0FA7       |         4007 |     3 | p1              | Wrong Answer 3                                                                             |
| 0x12B5       |         4789 |     3 | a2              | Which monster's effect does not require a coin toss?                                       |
| 0x0FA8       |         4008 |     3 | a2              | Which monster can be equipped with "%1"?                                                   |
| 0x1610       |         5648 |     3 | a2              | Which monster can be equipped with "%1"?                                                   |
| 0x1263       |         4707 |     3 | a1              | Which monster can be equipped with "%1"?                                                   |
| 0x107F       |         4223 |     3 | p1              | Which monster can be equipped with "%1"?                                                   |
| 0x0FF8       |         4088 |     3 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x18A6       |         6310 |     3 | a2              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x0FCC       |         4044 |     3 | a3              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x11E4       |         4580 |     3 | p1              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x1296       |         4758 |     3 | a1              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x1193       |         4499 |     3 | a2              | Due to the effect of "%1", which monster can you add to your hand?                         |
| 0x138C       |         5004 |     3 | a2              | Due to the effect of "%1", which monster can you add to your hand?                         |
| 0x18C9       |         6345 |     3 | a2              | Which monster is an Effect Monster?                                                        |
| 0x15E0       |         5600 |     3 | a2              | Which has the following effect: Destroy 1 face-down monster on your opponent's field.      |
| 0x1611       |         5649 |     3 | p1              | Due to the effect of "%1", which monster can you Special Summon from your hand/Deck/Gravey |
| 0x18AA       |         6314 |     3 | a3              | Which monster can you not add to your hand due to the effect of "%1"?                      |
| 0x1122       |         4386 |     3 | p1              | Which has the following effect: Destroy all monsters on your opponent's field.             |
| 0x1019       |         4121 |     3 | a3              | 3550                                                                                       |
| 0x1293       |         4755 |     3 | a2              | "%2" and which monster are Fusion-Material for "%1"?                                       |
| 0x1052       |         4178 |     3 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x1195       |         4501 |     3 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x117F       |         4479 |     3 | a2              | Which monster can receive the effect of "%1"?                                              |
| 0x11B9       |         4537 |     3 | a2              | Which monster can receive the effect of "%1"?                                              |
| 0x18FB       |         6395 |     3 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x1641       |         5697 |     2 | p1              | What do you need to Ritual Summon "%1"?                                                    |
| 0x1699       |         5785 |     2 | a3              | What do you need to Ritual Summon "%1"?                                                    |
| 0x0067       |          103 |     2 | p1              | Which monster's effect does not require a coin toss?                                       |
| 0x1914       |         6420 |     2 | a1              | Which monster's effect does not require a coin toss?                                       |
| 0x1912       |         6418 |     2 | a3              | Which monster's effect does not require a coin toss?                                       |
| 0x1580       |         5504 |     2 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x0FAC       |         4012 |     2 | a1              | Which monster can be equipped with "%1"?                                                   |
| 0x1288       |         4744 |     2 | a2              | Which monster can be equipped with "%1"?                                                   |
| 0x0FBE       |         4030 |     2 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x120A       |         4618 |     2 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x1457       |         5207 |     2 | a1              | Which monster can be equipped with "%1"?                                                   |
| 0x1336       |         4918 |     2 | a2              | Which %1 monster has the highest DEF?                                                      |
| 0x1295       |         4757 |     2 | a1              | Which %1 monster has the highest DEF?                                                      |
| 0x1584       |         5508 |     2 | a3              | Which %1 monster has the highest DEF?                                                      |
| 0x1292       |         4754 |     2 | a2              | Which %1 monster has the highest DEF?                                                      |
| 0x0FF0       |         4080 |     2 | a3              | Which %1 monster has the highest DEF?                                                      |
| 0x1110       |         4368 |     2 | a1              | Which %1 monster has the highest DEF?                                                      |
| 0x16B6       |         5814 |     2 | a2              | Which %1 monster has the highest DEF?                                                      |
| 0x1365       |         4965 |     2 | a2              | Which %1 monster has the highest DEF?                                                      |
| 0x183F       |         6207 |     2 | a2              | Which Spell is a Continuous Spell?                                                         |
| 0x17F1       |         6129 |     2 | a3              | Which Spell is a Continuous Spell?                                                         |
| 0x17FA       |         6138 |     2 | p1              | All these cards restore LP. Which one restores the most LP?                                |
| 0x1642       |         5698 |     2 | a1              | All these cards restore LP. Which one restores the most LP?                                |
| 0x1128       |         4392 |     2 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x17FB       |         6139 |     2 | p1              | Which monster can be equipped with "%1"?                                                   |
| 0x10CC       |         4300 |     2 | a2              | Which monster can be equipped with "%1"?                                                   |
| 0x11D3       |         4563 |     2 | a3              | Which monster can be equipped with "%1"?                                                   |
| 0x18AB       |         6315 |     2 | a2              | Which monster can be equipped with "%1"?                                                   |
| 0x18A8       |         6312 |     2 | a1              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x18A7       |         6311 |     2 | a3              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x0FCD       |         4045 |     2 | a2              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x1651       |         5713 |     2 | a2              | Which is not Fusion-Material needed to Fusion Summon "%1"?                                 |
| 0x1532       |         5426 |     2 | a3              | Due to the effect of "%1", which monster can you add to your hand?                         |
| 0x145D       |         5213 |     2 | p1              | 0                                                                                          |
| 0x1461       |         5217 |     2 | p1              | 1000                                                                                       |
| 0x1467       |         5223 |     2 | p1              | Send the top 2 cards in your Deck to the Graveyard                                         |
| 0x147C       |         5244 |     2 | p1              | After "%1" activates, which card will you play first due to its effect?                    |
| 0x1007       |         4103 |     2 | a1              | After "%1" activates, which card will you play first due to its effect?                    |
| 0x1008       |         4104 |     2 | a2              | After "%1" activates, which card will you play first due to its effect?                    |
| 0x147D       |         5245 |     2 | p1              | Which monster can destroy "%1" in battle?                                                  |
| 0x128F       |         4751 |     2 | a3              | 1500                                                                                       |
| 0x1500       |         5376 |     2 | a2              | Due to the effect of "%1", which card can you add from your Deck to your hand?             |
| 0x1526       |         5414 |     2 | p1              | If "%1" is on the field, which monster can be summoned without a Tribute?                  |
| 0x11DA       |         4570 |     2 | a3              | All monsters on your opponent's field                                                      |
| 0x15B1       |         5553 |     2 | a3              | Which monster is an Effect Monster?                                                        |
| 0x15F9       |         5625 |     2 | a3              | If you offer "%1" to activate "%2", which monster can you Special Summon from your Fusion  |
| 0x1377       |         4983 |     2 | a1              | Which has the following effect: Destroy 1 face-down monster on your opponent's field.      |
| 0x139F       |         5023 |     2 | a3              | Which has the following effect: Destroy 1 face-down monster on your opponent's field.      |
| 0x1619       |         5657 |     2 | p1              | Due to the effect of "%1", which monster can you Special Summon from your hand/Deck/Gravey |
| 0x1002       |         4098 |     2 | a1              | Due to the effect of "%1", which monster can you Special Summon from your hand/Deck/Gravey |
| 0x1878       |         6264 |     2 | a2              | Due to the effect of "%1", which monster can you Special Summon from your hand/Deck/Gravey |
| 0x1458       |         5208 |     2 | a3              | Due to the effect of "%1", which monster can you Special Summon from your hand/Deck/Gravey |
| 0x161D       |         5661 |     2 | p1              | Due to the effect of "%1", which monster can you Special Summon from your Fusion Deck?     |
| 0x1645       |         5701 |     2 | p1              | 1800                                                                                       |
| 0x1157       |         4439 |     2 | a3              | Which card allows you to Special Summon "%1" from your Deck?                               |
| 0x10CB       |         4299 |     2 | a1              | When adding ATK and DEF together, which monster has the greatest total?                    |
| 0x0FD1       |         4049 |     2 | a3              | When adding ATK and DEF together, which monster has the greatest total?                    |
| 0x0FBB       |         4027 |     2 | p1              | "%2" and which monster are Fusion-Material for "%1"?                                       |
| 0x147B       |         5243 |     2 | a3              | Which Spell Card does not require "%1" to activate?                                        |
| 0x0FE0       |         4064 |     2 | a1              | Which monster can you not add to your hand due to the effect of "%1"?                      |
| 0x0FE5       |         4069 |     2 | p1              | Which has the following effect: For one time only, all battle damage you receive becomes 0 |
| 0x128C       |         4748 |     2 | a1              | Which has the effect to summon "%1"?                                                       |
| 0x126F       |         4719 |     2 | a3              | Which has the effect to summon "%1"?                                                       |
| 0x1179       |         4473 |     2 | a2              | 2700                                                                                       |
| 0x11C3       |         4547 |     2 | a2              | Which has the following effect: Add a Spell Card in your Graveyard to your hand.           |
| 0x1163       |         4451 |     2 | a2              | You have 1 "%1" in your hand, 1 in your Deck and 1 in your Graveyard. If you use the effe  |
| 0x1218       |         4632 |     2 | a3              | You have 1 "%1" in your hand, 1 in your Deck and 1 in your Graveyard. If you use the effe  |
| 0x1112       |         4370 |     2 | a1              | 3550                                                                                       |
| 0x14FE       |         5374 |     2 | a1              | Which monster can you Ritual Summon with "%1"?                                             |
| 0x1284       |         4740 |     2 | p1              | Which card allows you to Special Summon "%1"?                                              |
| 0x1283       |         4739 |     2 | a1              | Which card allows you to Special Summon "%1"?                                              |
| 0x1291       |         4753 |     2 | a1              | "%2" and which monster are Fusion-Material for "%1"?                                       |
| 0x1294       |         4756 |     2 | a3              | "%2" and which monster are Fusion-Material for "%1"?                                       |
| 0x129E       |         4766 |     2 | p1              | When your opponent's monster attacks "Reflect Bounder" while it is in Defense Position     |
| 0x1273       |         4723 |     2 | a3              | The ATK of "%1" increases when "%2" or which other card is in your Graveyard?              |
| 0x12CF       |         4815 |     2 | p1              | When activating "%1", which monster must you offer?                                        |
| 0x12B4       |         4788 |     2 | p1              | 2050                                                                                       |
| 0x12E9       |         4841 |     2 | p1              | Face-down Defense Position monster                                                         |
| 0x1307       |         4871 |     2 | p2              | Face-down Defense Position monster                                                         |
| 0x10FF       |         4351 |     2 | p3              | Face-down Defense Position monster                                                         |
| 0x1506       |         5382 |     2 | a3              | Due to the effect of "%1", which monster can you Special Summon from your Deck?            |
| 0x15B0       |         5552 |     2 | a1              | Due to the effect of "%1", which monster can you Special Summon from your Deck?            |
| 0x1705       |         5893 |     2 | a1              | Due to the effect of "%1", which monster can you Special Summon from your Deck?            |
| 0x133F       |         4927 |     2 | p1              | Due to the effect of "%1", which monster can you Special Summon from your Deck?            |
| 0x11D7       |         4567 |     2 | a2              | Due to the effect of "%1", which monster can you Special Summon from your Deck?            |
| 0x102B       |         4139 |     2 | a2              | Which monster can receive the effect of "%1"?                                              |
| 0x157D       |         5501 |     2 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x1269       |         4713 |     2 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x10B6       |         4278 |     2 | a2              | Which monster can receive the effect of "%1"?                                              |
| 0x10C9       |         4297 |     2 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x100B       |         4107 |     2 | p2              | Which monster can receive the effect of "%1"?                                              |
| 0x1151       |         4433 |     2 | a2              | Which monster can receive the effect of "%1"?                                              |
| 0x120B       |         4619 |     2 | a3              | Which monster can receive the effect of "%1"?                                              |
| 0x1188       |         4488 |     2 | a1              | Which monster can receive the effect of "%1"?                                              |
| 0x0FC6       |         4038 |     2 | p1              | Which monster can receive the effect of "%1"?                                              |
| 0x122F       |         4655 |     2 | p2              | Which monster can receive the effect of "%1"?                                              |
| 0x17EF       |         6127 |     2 | a1              | Which monster can receive the effect of "%1"?                                              |
| 0x18F6       |         6390 |     2 | p1              | Which monster can receive the effect of "%1"?                                              |
| 0x13AD       |         5037 |     1 | a1              | Wrong Answer 3                                                                             |
| 0x1370       |         4976 |     1 | a2              | Wrong Answer 3                                                                             |
| 0x1334       |         4916 |     1 | a3              | Wrong Answer 3                                                                             |
| 0x1659       |         5721 |     1 | a1              | What do you need to Ritual Summon "%1"?                                                    |
| 0x15E1       |         5601 |     1 | a2              | What do you need to Ritual Summon "%1"?                                                    |
| 0x12C2       |         4802 |     1 | a1              | What do you need to Ritual Summon "%1"?                                                    |
| 0x125C       |         4700 |     1 | a2              | What do you need to Ritual Summon "%1"?                                                    |

## Practical Notes for Further RE

- To decode token IDs to card names, trace the runtime lookup used for `%1/%2/%3` substitution in the written-exam UI code.
- The lookup table is separate from `card.json`; the values in these records are internal text/token IDs.
- A good next target is locating the function that consumes records with `magic=0x31` and shuffles 3 answers before display.

## Answer Key Cross-Check (Order-Safe)

Method used:

- Matched answer-key questions to in-game records by question text/template.
- Treated only the in-game first answer slot as canonical correct (`a1`) for ID-based records.
- Ignored answer-key ordering for wrong answers (`a2`/`a3`), since game display order is shuffled.
- Added a one-to-one filter (each key question matched to at most one game record) to reduce template-collision noise.

Result summary:

- key questions parsed: 201
- game records parsed: 170
- one-to-one matched pairs: 58
- repeated card names found in matched set: 3

Repeated cards and candidate token IDs:

- Dark Magic Ritual: used in 2 matched questions, tokens `0x0FCB`, `0x1659`
- Relinquished: used in 2 matched questions, tokens `0x1281`, `0x1284`
- Ritual Weapon: used in 2 matched questions, tokens `0x0001`, `0x17FA`

Index hypothesis test (`token_id = card_index + constant`):

- Tested on 56 one-to-one name/token pairs.
- No dominant constant offset appeared (both 0-based and 1-based deltas were mostly singletons).
- Current evidence argues against a simple single-offset mapping from exam token IDs to `card.json` list index.

Generated data files for reruns:

- `tmp/generated/exam_key_onetoone.json`
- `tmp/generated/exam_key_bijective.json`
- `tmp/generated/exam_key_strict_mapping.json`

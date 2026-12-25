#ifndef CARD_STATS_H
#define CARD_STATS_H

#include "card_types.h"

/* table: card_stats (tools/name_literals.py --masks names the masks of code that loads it) */

/* The packed stat word of a card (card_stats[card number], one u32 each; tools/export_cards.py
   unpack_stats). ATK/DEF are stored / 10. Spell and Trap cards (race 22 / 21) keep their
   subtype in bits 17..19 instead: SpellTrapStats. The game reads the fields with masks and
   shifts on the whole word, not as bitfields (agbcc's bitfield reads load narrower units), so C
   uses the CARD_STATS_* getters (static inline, which agbcc inlines at -O2); the structs give the layout and the asm its
   CardStats_<field>_MASK/_SHIFT names. A DuelCard holds the current values in its own layout. */
struct CardStats
{
    u32 def:9;
    u32 atk:9;
    enum CardCategory category:2;
    enum Type race:5;
    u32 level:4;
    enum Attribute attribute:3;
};
ASSERT_SIZE(CardStats, 0x4);

struct SpellTrapStats
{
    u32 unk_0_0:17;
    enum SpellTrapSubtype subtype:3;
    enum Type race:5;
    u32 unk_0_25:7;
};
ASSERT_SIZE(SpellTrapStats, 0x4);

static inline s32 CARD_STATS_DEF(s32 w) {
    return w & 511;
}
static inline u32 CARD_STATS_ATK(s32 w) {
    return (u32)(w << 14) >> 23;
}
static inline enum CardCategory CARD_STATS_CATEGORY(s32 w) {
    return (u32)(w & 192 << 12) >> 18;
}
static inline enum SpellTrapSubtype CARD_STATS_SUBTYPE(s32 w) {
    return (u32)(w & 224 << 12) >> 17;
}
static inline u32 CARD_STATS_RACE(s32 w) {
    return (u32)(w & 248 << 17) >> 20;
}
static inline u32 CARD_STATS_LEVEL(s32 w) {
    return (u32)(w & 240 << 21) >> 25;
}
static inline enum Attribute CARD_STATS_ATTRIBUTE(s32 w) {
    return (u32)w >> 29;
}
/* monster races run 1..TYPE_REPTILE; TYPE_TRAP and TYPE_SPELL follow */
/* a macro, not an inline function: as a function, agbcc materializes the 0/1 result before a branch */
#define CARD_STATS_IS_MONSTER(w) (CARD_STATS_RACE(w) <= TYPE_REPTILE)

#endif

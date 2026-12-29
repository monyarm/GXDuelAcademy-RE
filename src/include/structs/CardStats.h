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
    u32 unused_0_0:17; /* Spell and Trap cards have no ATK or DEF */
    enum SpellTrapSubtype subtype:3;
    enum Type race:5;
    u32 unused_0_25:7;
};
ASSERT_SIZE(SpellTrapStats, 0x4);

/* CARD_STATS_<FIELD>(stats): the `bits` bits of the word from bit `first` on. Two fields are shifted out instead of
   masked, which the original's code shows. */
#define DEFINE_CARD_STATS_FIELD(type, FIELD, first, bits)                \
    static inline type CARD_STATS_##FIELD(s32 stats) {                   \
        return (u32)(stats & ((1 << (bits)) - 1) << (first)) >> (first); \
    }
#define DEFINE_SHIFTED_CARD_STATS_FIELD(type, FIELD, first, bits)        \
    static inline type CARD_STATS_##FIELD(s32 stats) {                   \
        return (u32)(stats << (32 - (first) - (bits))) >> (32 - (bits)); \
    }
DEFINE_CARD_STATS_FIELD(enum CardCategory, CATEGORY, 18, 2)
DEFINE_CARD_STATS_FIELD(enum SpellTrapSubtype, SUBTYPE, 17, 3)
DEFINE_CARD_STATS_FIELD(u32, RACE, 20, 5)
DEFINE_CARD_STATS_FIELD(u32, LEVEL, 25, 4)
DEFINE_SHIFTED_CARD_STATS_FIELD(enum Attribute, ATTRIBUTE, 29, 3)

/* macros, as an inline function computes them before the address they are stored to */
#define CARD_STATS_DEF(stats) ((s32)((stats) & 0x1FF))
#define CARD_STATS_ATK(stats) ((u32)((stats) << 14) >> 23)

/* monster races run 1..TYPE_REPTILE; TYPE_TRAP and TYPE_SPELL follow */
/* a macro, not an inline function: as a function, agbcc materializes the 0/1 result before a branch */
#define CARD_STATS_IS_MONSTER(w) (CARD_STATS_RACE(w) <= TYPE_REPTILE)

#endif

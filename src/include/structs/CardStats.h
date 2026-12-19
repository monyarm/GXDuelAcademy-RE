#ifndef CARD_STATS_H
#define CARD_STATS_H

#include "card_types.h" /* enum Type, Attribute, CardCategory, SpellTrapSubtype (tools/format_types.py) */

/* table: card_stats (tools/name_literals.py --masks names the masks of code that loads it) */

/* The packed stat word of a card (card_stats[card number], one u32 each; tools/export_cards.py
   unpack_stats). ATK/DEF are stored / 10. Spell and Trap cards (race 22 / 21) keep their
   subtype in bits 17..19 instead: SpellTrapStats. The game reads the fields with masks and
   shifts on the whole word, not as bitfields (agbcc's bitfield reads load narrower units), so C
   uses the CARD_STATS_* macros; the structs give the layout and the asm its
   CardStats_<field>_MASK/_SHIFT names. A DuelCard holds the current values in its own layout. */
struct CardStats
{
    u32 def:9;
    u32 atk:9;
    u32 category:2; /* categories.csv */
    u32 race:5;     /* races.csv (21 trap, 22 spell) */
    u32 level:4;
    u32 attribute:3; /* attributes.csv */
}; /* size 0x4 */

struct SpellTrapStats
{
    u32 unk_0_0:17;
    u32 subtype:3; /* spelltrap_subtypes.csv */
    u32 race:5;
    u32 unk_0_25:7;
}; /* size 0x4 */

#define CARD_STATS_DEF(w)       ((w) & 511)
#define CARD_STATS_ATK(w)       ((u32)((w) << 14) >> 23)
#define CARD_STATS_CATEGORY(w)  ((u32)((w) & 192 << 12) >> 18)
#define CARD_STATS_SUBTYPE(w)   ((u32)((w) & 224 << 12) >> 17)
#define CARD_STATS_RACE(w)      ((u32)((w) & 248 << 17) >> 20)
#define CARD_STATS_LEVEL(w)     ((u32)((w) & 240 << 21) >> 25)
#define CARD_STATS_ATTRIBUTE(w) ((u32)(w) >> 29)
/* monster races run 1..TYPE_REPTILE; TYPE_TRAP and TYPE_SPELL follow */
#define CARD_STATS_IS_MONSTER(w) (CARD_STATS_RACE(w) <= TYPE_REPTILE)

#endif

#ifndef TRUNK_FILTER_H
#define TRUNK_FILTER_H

#include "global.h"

/* which cards of the trunk to count or list: those of some kinds, with a stat that compares to a value */

enum TrunkFilterKind
{
    FILTER_NORMAL_MONSTERS = 1 << 0, /* the monsters' in the order of enum CardCategory */
    FILTER_EFFECT_MONSTERS = 1 << 1,
    FILTER_FUSION_MONSTERS = 1 << 2,
    FILTER_RITUAL_MONSTERS = 1 << 3,
    FILTER_MONSTERS =
        FILTER_NORMAL_MONSTERS | FILTER_EFFECT_MONSTERS | FILTER_FUSION_MONSTERS | FILTER_RITUAL_MONSTERS,
    FILTER_SPELLS = 1 << 7,
    FILTER_TRAPS = 1 << 8,
    FILTER_ALL_CARDS = FILTER_MONSTERS | FILTER_SPELLS | FILTER_TRAPS,
};
typedef enum TrunkFilterKind TrunkFilterKind16 __attribute__((mode(HI)));

enum CardStat
{
    CARD_STAT_NONE = 0, /* every card passes */
    CARD_STAT_ATTRIBUTE = 1,
    CARD_STAT_TYPE = 2,
    CARD_STAT_SUBTYPE = 3,
    CARD_STAT_LEVEL = 4,
    CARD_STAT_ATK = 5,
    CARD_STAT_DEF = 6,
};
typedef enum CardStat CardStat16 __attribute__((mode(HI)));

enum Comparison
{
    COMPARE_NONE = 0,
    COMPARE_EQUAL = 1,
    COMPARE_LESS = 2,
    COMPARE_GREATER = 3,
    COMPARE_AT_MOST = 4,
    COMPARE_AT_LEAST = 5,
};
typedef enum Comparison Comparison16 __attribute__((mode(HI)));

/* what the event of a present asks for */
#define GIFT_CARD_FILTER FILTER_MONSTERS, CARD_STAT_LEVEL, COMPARE_AT_LEAST, 4

s32 GetCardStat(u16 card, CardStat16 stat);
s32 CompareValuesByOperator(Comparison16 op, u16 left, u16 right);
s32 CountUnusedCards(u16 *counts, TrunkFilterKind16 kinds, CardStat16 stat, Comparison16 op, u16 value);
void FillListWithUnusedCards(u16 list, TrunkFilterKind16 kinds, CardStat16 stat, Comparison16 op, u16 value);
s32 OpenFilteredTrunkList(u16 must_choose, TrunkFilterKind16 kinds, CardStat16 stat, Comparison16 op,
                          u16 value);

#endif

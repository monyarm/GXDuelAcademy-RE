#ifndef GAME_CARD_H
#define GAME_CARD_H

#include "structs/CardStats.h"
#include "upper.h"

extern s32 card_stats[];
/* the same as card_stats[card], but the compiler does not move the address out of a loop */
static inline u32 GetCardStats(u32 card) {
    return card_stats[card];
}
extern u16 card_total_number;
extern u16 card_number_to_id[];

s32 IsFusionMonster(u16 card);
s32 IsRitualMonster(u16 card);
u16 CardIdToNumber(u16 card_id);

/* the monster's category, or one for a Spell or Trap: the picture of the card's frame */
#define CARD_KIND_SPELL 7
#define CARD_KIND_TRAP  8
#define CARD_KIND(stats)                                     \
    (CARD_STATS_RACE(stats) == TYPE_SPELL  ? CARD_KIND_SPELL \
     : CARD_STATS_RACE(stats) == TYPE_TRAP ? CARD_KIND_TRAP  \
                                           : CARD_STATS_CATEGORY(stats))

/* the categories with a summoning rule of their own, one per line */
// clang-format off
#define EXTRA_DECK_CATEGORIES(X, ...) \
    X(CATEGORY_FUSION, __VA_ARGS__)

#define NON_STANDARD_CATEGORIES(X, ...) \
    X(CATEGORY_RITUAL, __VA_ARGS__)
// clang-format on

#define CATEGORY_CASE(name, ...)           case name:
#define OR_IS_CATEGORY(name, category)     || (category) == name
#define IS_EXTRA_DECK_CATEGORY(category)   (0 EXTRA_DECK_CATEGORIES(OR_IS_CATEGORY, category))
#define IS_EXTRA_DECK_CATEGORY_CASES       EXTRA_DECK_CATEGORIES(CATEGORY_CASE)
#define IS_NON_STANDARD_CATEGORY(category) (0 NON_STANDARD_CATEGORIES(OR_IS_CATEGORY, category))
#define IS_NON_STANDARD_CATEGORY_CASES     NON_STANDARD_CATEGORIES(CATEGORY_CASE)

#define DEFINE_IS_CATEGORY_MONSTER(Category)                                         \
    s32 Is##Category##Monster(u16 card) {                                            \
        if (CARD_STATS_IS_MONSTER(card_stats[card]) &&                               \
            CARD_STATS_CATEGORY(card_stats[card]) == ENUM_NAME(CATEGORY_, Category)) \
            return 1;                                                                \
        else return 0;                                                               \
    }

#define IS_RITUAL_SPELL(card)                           \
    (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL && \
     CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_RITUAL)

#endif

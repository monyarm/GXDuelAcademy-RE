#include "global.h"
#include "game/card.h"

/* the place of a card's kind in a list sorted by kind: Monsters by category, Spells, Traps; -3 for no card */
s32 GetCardKindOrder(u16 card) {
    enum Type race;

    if (card > card_total_number || card == 0) return -3;
    race = CARD_STATS_RACE(card_stats[card]);
    if (race != TYPE_SPELL) {
        if (race != TYPE_TRAP) return CARD_STATS_CATEGORY(card_stats[card]);
        return 8;
    }
    return 7;
}

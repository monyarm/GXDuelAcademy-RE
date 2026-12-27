#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "structs/CardStats.h"
#include "structs/SaveData.h"

void CountCardsInDecks(u16 *counts);
void FastClearMemory(void *dst, s32 size);
s32 GetCardStat(u16 card, u16 stat);
s32 CompareValuesByOperator(u16 op, u16 a, u16 b);

/* counts the cards of the trunk that are in no deck, of the categories in a mask (bit 7 Spells, bit 8
   Traps) and with a stat that compares to a value; `counts`, if given, gets the number of each */
u16 CountUnusedCards(u16 *counts, u16 categories, u16 stat, u16 op, u16 value) {
    u16 used[card_total_number + 1];
    u16 total = 0;
    s32 card;

    CountCardsInDecks(used);
    if (counts) FastClearMemory(counts, (card_total_number + 1) * 2);
    for (card = 1; card <= card_total_number; card++) {
        s32 count = LOW_BYTE(SaveData.cards[card - 1].count) - used[card];
        s32 bit;
        s32 number;

        if (count <= 0) continue;
        bit = 8;
        if (CARD_STATS_RACE(card_stats[card]) != TYPE_SPELL) {
            if (!((CARD_STATS_RACE(card_stats[card]) != TYPE_TRAP
                       ? categories >> CARD_STATS_CATEGORY(card_stats[card])
                       : categories >> bit) &
                  1))
                continue;
        } else {
            bit = 7;
            if (!HAS_BIT(categories, bit)) continue;
        }
        number = GetCardStat(card, stat);
        if (number >= 0 && !(u16)CompareValuesByOperator(op, number, value)) continue;
        total += count;
        if (counts) counts[card] = count;
    }
    return total;
}

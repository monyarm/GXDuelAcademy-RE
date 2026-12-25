#include "global.h"
#include "structs/CardListData.h"

void AddToCardGroups(struct CardListHalf *half, u16 card, u32 row);
void CountUnusedCards(u16 *counts, u16, u16, u16, u16);
extern u16 card_total_number;

/* fills a list with the cards CountUnusedCards counts for a condition */
void FillListWithUnusedCards(u16 list, u16 categories, u16 stat, u16 op, u16 value) {
    u16 counts[card_total_number + 1];
    struct CardListHalf *half = &CardListData.lists[list];
    u16 row = 0;
    s32 card;

    CountUnusedCards(counts, categories, stat, op, value);
    for (card = 1; card <= card_total_number; card++) {
        s32 count = counts[card];
        struct CardListEntry *entry = &half->entries[row];

        if (count > 0) {
            entry->location = count;
            entry->card = card;
            entry->mark = 0;
            AddToCardGroups(&CardListData.lists[list], card, row);
            row++;
        }
    }
    CardListData.lists[list].count = row;
    CardListData.lists[list].source = CARD_LIST_TRUNK;
}

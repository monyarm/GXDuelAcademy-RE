#include "global.h"
#include "structs/CardListData.h"

void AddToCardGroups(struct CardListHalf *half, u16 card, u32 row);
void CountUnusedCards(u16 *counts, u16, u16, u16, u16);
extern u16 card_total_number;

/* fills a list with the cards CountUnusedCards counts for a condition */
void FillListWithUnusedCards(u16 list, u16 a1, u16 a2, u16 a3, u16 a4) {
    u16 counts[card_total_number + 1];
    struct CardListHalf *half = &CardListData.unk_0[list];
    u16 row = 0;
    s32 card;

    CountUnusedCards(counts, a1, a2, a3, a4);
    for (card = 1; card <= card_total_number; card++) {
        s32 count = counts[card];
        struct CardListEntry *entry = &half->entries[row];

        if (count > 0) {
            entry->location = count;
            entry->card = card;
            entry->unk_0_19 = 0;
            AddToCardGroups(&CardListData.unk_0[list], card, row);
            row++;
        }
    }
    CardListData.unk_0[list].count = row;
    CardListData.unk_0[list].unk_70BC_0 = 0;
}

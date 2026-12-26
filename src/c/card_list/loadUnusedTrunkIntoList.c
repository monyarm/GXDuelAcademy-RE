#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

void AddToCardGroups(struct CardListHalf *half, u16 card, u32 row);
void CountCardsInDecks(u16 *used);
extern u16 card_total_number;

/* fills a list with the copies in the trunk that no deck uses */
void LoadUnusedTrunkIntoList(u16 list) {
    struct CardListHalf *half = &CardListData.lists[list];
    u16 used[card_total_number + 1];
    u16 row = 0;
    s32 card;

    CountCardsInDecks(used);
    for (card = 1; card <= card_total_number; card++) {
        s32 count = LOW_BYTE(SaveData.cards[card - 1].count) - used[card];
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

#include "global.h"
#include "structs/CardListData.h"

void SortCardListByKey(u32 list, enum CardListGroup group, u32 key, u32);
void ClearSavedDeck(s32 deck);
void AddCardToSideDeck(u32 deck, u16 card);
void AddCardToMainDeck(u32 deck, u16 card);
void UpdateHeadChecksum(void);

/* the first list is the main deck, the second the side deck */
void SaveSideDecking(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 i, copy;
    struct CardListEntry *entry;

    ClearSavedDeck(CardListData.deck);
    SortCardListByKey(0, CARD_GROUP_ALL, 0, 0);
    for (i = 0; i < list->group_counts[0]; i++) {
        entry = &list->entries[list->groups[CARD_GROUP_ALL][i]];

        for (copy = 0; copy < entry->location; copy++) AddCardToMainDeck(CardListData.deck, entry->card);
    }
    list = &CardListData.lists[1];
    SortCardListByKey(1, CARD_GROUP_ALL, 0, 0);
    for (i = 0; i < list->group_counts[0]; i++) {
        entry = &list->entries[list->groups[CARD_GROUP_ALL][i]];

        for (copy = 0; copy < entry->location; copy++) AddCardToSideDeck(CardListData.deck, entry->card);
    }
    UpdateHeadChecksum();
}

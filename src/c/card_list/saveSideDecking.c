#include "global.h"
#include "structs/CardListData.h"

void SortCardListByKey(u32 half, u32 sort, u32 key, u32);
void ClearSavedDeck(s32 deck);
void AddCardToSideDeck(u32 deck, u16 card);
void AddCardToMainDeck(u32 deck, u16 card);
void UpdateHeadChecksum(void);

/* saves the deck after cards were moved between its main deck (the first list) and side deck (the second) */
void SaveSideDecking(void) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    s32 i, copy;
    struct CardListEntry *entry;

    ClearSavedDeck(CardListData.deck);
    SortCardListByKey(0, 0, 0, 0);
    for (i = 0; i < list->unk_12C0[0]; i++) {
        entry = &list->entries[list->unk_12E8[0][i]];

        for (copy = 0; copy < entry->location; copy++) AddCardToMainDeck(CardListData.deck, entry->card);
    }
    list = &CardListData.unk_0[1];
    SortCardListByKey(1, 0, 0, 0);
    for (i = 0; i < list->unk_12C0[0]; i++) {
        entry = &list->entries[list->unk_12E8[0][i]];

        for (copy = 0; copy < entry->location; copy++) AddCardToSideDeck(CardListData.deck, entry->card);
    }
    UpdateHeadChecksum();
}

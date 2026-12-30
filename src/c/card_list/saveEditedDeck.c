#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* the second list's half and what follows it, seen from there */
struct SecondHalf
{
    u8 unk_0[0x70C6];
    u8 unk_70C6_0:3;
    u8 deck:4; /* CardListData.deck */
};
void GroupCardListEntries(u32 half, enum DeckPart which);
void SortCardListByKey(u32 list, enum CardListGroup group, u32 key, u32);
void ClearSavedDeck(s32 deck);
void AddCardToSideDeck(u32 deck, u16 card);
void AddCardToMainDeck(u32 deck, u16 card);
void UpdateHeadChecksum(void);

/* writes the edited deck back to the save data: of each card the side deck's copies, then the main deck's */
void SaveEditedDeck(void) {
    struct CardListHalf *list = &CardListData.lists[1];
    s32 i, copy;

    GroupCardListEntries(1, DECK_PART_ALL);
    SortCardListByKey(1, CARD_GROUP_ALL, SORT_BY_NUMBER, 0);
    ClearSavedDeck(((struct SecondHalf *)list)->deck);
    for (i = 0; i < list->group_counts[0]; i++) {
        struct CardListEntry *entry = &list->entries[list->groups[CARD_GROUP_ALL][i]];

        for (copy = 0; copy < entry->location; copy++) {
            if (entry->mark > copy) AddCardToSideDeck(CardListData.deck, entry->card);
            else AddCardToMainDeck(CardListData.deck, entry->card);
        }
    }
    UpdateHeadChecksum();
}

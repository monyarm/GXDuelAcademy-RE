#include "global.h"
#include "structs/CardListData.h"

/* the second list's half and what follows it, seen from there */
struct SecondHalf
{
    u8 unk_0[0x70C6];
    u8 unk_70C6_0:3;
    u8 deck:4; /* CardListData.deck */
};
void GroupCardListEntries(u32 half, u32 a1);
void SortCardListByKey(u32 half, u32 a1, u32 a2, u32 a3);
void ClearSavedDeck(s32 deck);
void AddCardToSideDeck(u32 deck, u16 card);
void AddCardToMainDeck(u32 deck, u16 card);
void UpdateHeadChecksum(void);

/* writes the edited deck back to the save data: of each card the side deck's copies, then the main deck's */
void SaveEditedDeck(void) {
    struct CardListHalf *list = &CardListData.unk_0[1];
    s32 i, copy;

    GroupCardListEntries(1, 0);
    SortCardListByKey(1, 0, 0, 0);
    ClearSavedDeck(((struct SecondHalf *)list)->deck);
    for (i = 0; i < list->unk_12C0[0]; i++) {
        struct CardListEntry *entry = &list->entries[list->unk_12E8[0][i]];

        for (copy = 0; copy < entry->location; copy++) {
            if (entry->unk_0_19 > copy) AddCardToSideDeck(CardListData.deck, entry->card);
            else AddCardToMainDeck(CardListData.deck, entry->card);
        }
    }
    UpdateHeadChecksum();
}

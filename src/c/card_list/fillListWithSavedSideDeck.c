#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

void AddCardToList(u32, u32, u32, u32 list, u32 card);
void RegroupCardList(u32 list);

void FillListWithSavedSideDeck(u16 list, u16 deck) {
    s32 i;

    CardListData.lists[list].count = 0;
    CardListData.lists[list].source = CARD_LIST_SIDE_DECK;
    for (i = 0; i < SaveData.decks[deck].side_count; i++)
        AddCardToList(0, 0, 0, list, SaveData.side_decks[deck][i]);
    RegroupCardList(list);
}

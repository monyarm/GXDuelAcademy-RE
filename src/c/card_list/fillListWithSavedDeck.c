#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

void AddCardToList(u32 redraw, u32 append, u32 side, u32 list, u32 card);
void RegroupCardList(u32 list);
void SortCardListByKey(u32 list, enum CardListGroup group, u32 key, u32 descending);

/* with its Fusion Monsters */
void FillListWithSavedDeck(u16 half, u16 deck) {
    struct CardListHalf *list = &CardListData.lists[half];
    s32 i;

    list->count = 0;
    list->source = CARD_LIST_SAVED_DECK;
    for (i = 0; i < SaveData.decks[deck].main_count; i++)
        AddCardToList(0, 0, 0, half, SaveData.main_decks[deck][i]);
    for (i = 0; i < SaveData.decks[deck].fusion_count; i++)
        AddCardToList(0, 0, 0, half, SaveData.fusion_decks[deck][i]);
    RegroupCardList(half);
    SortCardListByKey(half, list->group, list->group_orders[list->group], 0);
}

#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void AddCardToList(u32 redraw, u32 append, u32 side, u32 list, u32 card);
void GroupCardListEntries(u32 list, enum DeckPart part);
void SortCardListByKey(u32 list, enum CardListGroup group, u32 key, u32 descending);

void FillListWithEditedDeck(u16 half, u16 deck) {
    struct CardListHalf *list = &CardListData.lists[half];
    s32 i;

    list->count = 0;
    list->source = CARD_LIST_DECK;
    for (i = 0; i < SaveData.decks[deck].main_count; i++)
        AddCardToList(0, 0, 0, half, SaveData.main_decks[deck][i]);
    for (i = 0; i < SaveData.decks[deck].side_count; i++)
        AddCardToList(0, 0, 1, half, SaveData.side_decks[deck][i]);
    for (i = 0; i < SaveData.decks[deck].fusion_count; i++)
        AddCardToList(0, 0, 0, half, SaveData.fusion_decks[deck][i]);
    GroupCardListEntries(half, CardListScreen.deck_part);
    SortCardListByKey(half, list->group, list->group_orders[list->group], 0);
}

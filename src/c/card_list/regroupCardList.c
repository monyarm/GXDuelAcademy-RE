#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void GroupCardListEntries(u16 half, DeckPart16);
void AddToCardGroups(struct CardListHalf *list, u16 card, u16 index);

void RegroupCardList(u16 half) {
    struct CardListHalf *list = &CardListData.lists[half];
    s32 i;

    if (list->source == CARD_LIST_DECK) GroupCardListEntries(half, CardListScreen.deck_part);
    FastClearMemory(list->group_counts, sizeof(list->group_counts));
    for (i = 0; i < list->count; i++) AddToCardGroups(list, GetCardListCard(half, i), i);
}

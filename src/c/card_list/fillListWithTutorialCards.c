#include "global.h"
#include "structs/CardListData.h"
#include "structs/Tutorial.h"

u16 CardIdToNumber(u16 card);
void AddCopyToCardList(u32 card);
void AddCardToList(u32 redraw, u32 append, u32 side, u32 list, u32 card);
void RegroupCardList(u32 list);
void SortCardListByKey(u32 list, enum CardListGroup group, u32 key, u32 descending);

/* the first list gets the cards of every deck */
void FillListWithTutorialCards(u16 half, u16 deck) {
    struct CardListHalf *list = &CardListData.lists[half];
    s32 count = 94;
    s32 i;
    s32 wanted;

    if (half != 0) {
        wanted = deck;
        list->source = CARD_LIST_DECK;
    }
    list->count = 0;
    for (i = 0; i < count; i++) {
        const struct TutorialCard *entry = &tutorial_cards[i];
        u16 card;

        if (half != 0 && wanted != entry->deck) continue;
        card = CardIdToNumber(entry->card);
        if (half == 0) AddCopyToCardList(card);
        else if (entry->in_side_deck) AddCardToList(0, 0, 1, half, card);
        else AddCardToList(0, 0, 0, half, card);
    }
    RegroupCardList(half);
    SortCardListByKey(half, list->group, list->group_orders[list->group], 0);
}

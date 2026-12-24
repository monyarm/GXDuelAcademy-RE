#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
s32 GetRelatedCards(u16 card);
void LoadListButton(u32, u32);

/* or hides it */
void ShowRelatedCardsEntry(u16 shown) {
    if (CardListScreen.related_shown == shown) return;
    if (shown == 0) CardListScreen.related_shown = 0;
    else if (CardListData.screen == LIST_SCREEN_DECK_EDITOR &&
             GetRelatedCards(GetCardListCard(CardListData.active_list,
                                             CardListData.lists[CardListData.active_list].chosen)))
        CardListScreen.related_shown = shown;
    if (CardListScreen.related_shown == shown && CardListScreen.menu_entry == 0)
        LoadListButton(1, CardListScreen.menu_entry);
}

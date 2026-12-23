#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
s32 F_080B5C7C(u16 card);
void F_080AE458(u32, u32);

/* shows the menu entry for the chosen card's related cards, or hides it */
void ShowRelatedCardsEntry(u16 shown) {
    if (CardListScreen.related_shown == shown) return;
    if (shown == 0) CardListScreen.related_shown = 0;
    else if (CardListData.unk_E188_11 == 1 &&
             F_080B5C7C(GetCardListCard(CardListData.unk_E188_15,
                                        CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_0)))
        CardListScreen.related_shown = shown;
    if (CardListScreen.related_shown == shown && CardListScreen.menu_entry == 0)
        F_080AE458(1, CardListScreen.menu_entry);
}

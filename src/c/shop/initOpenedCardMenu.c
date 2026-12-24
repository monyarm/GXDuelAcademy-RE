#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
s32 ShouldConfirmActivation(u16 card);
void LoadCardListMenuPictures(void);
void LoadListButton(u32, u32);

void InitOpenedCardMenu(void) {
    s32 i;
    u16 card = GetCardListCard(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen);

    CardListScreen.menu_entries = 0x2018;
    if (ShouldConfirmActivation(card)) CardListScreen.menu_entries |= 0x1000;
    if (card == 0) CardListScreen.menu_entries &= ~0x1010;
    if (!(CardListScreen.menu_entries >> CardListScreen.menu_entry & 1)) {
        for (i = 0; i < 16; i++) {
            if (CardListScreen.menu_entries >> i & 1) {
                CardListScreen.menu_entry = i;
                break;
            }
        }
    }
    LoadCardListMenuPictures();
    LoadListButton(1, CardListScreen.menu_entry);
}

#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 GetCardListCard(u32 list, u32 entry);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawCardListCursor(void);

/* shows the active list as pictures or as names; the chosen card stays in view */
void ToggleListPictures(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    s32 count = list->group_counts[list->group];
    u16 at = CardListScreen.scroll[CardListData.active_list].top +
             CardListScreen.scroll[CardListData.active_list].cursor;

    switch (CardListScreen.scroll[CardListData.active_list].as_pictures) {
        case 0:
            CardListScreen.scroll[CardListData.active_list].as_pictures = 1;
            if ((s32)at < CARDS_IN_ROW(35, 45, 70, )) {
                CardListScreen.scroll[CardListData.active_list].top = 0;
            } else {
                CardListScreen.scroll[CardListData.active_list].top =
                    at - (CARDS_IN_ROW(28, 36, 56, ) + (s32)at % CARDS_IN_ROW(7, 9, 14, ));
            }
            CardListScreen.scroll[CardListData.active_list].cursor =
                at - CardListScreen.scroll[CardListData.active_list].top;
            break;
        case 1:
            CardListScreen.scroll[CardListData.active_list].as_pictures = 0;
            if (at < 5) {
                CardListScreen.scroll[CardListData.active_list].top = 0;
                CardListScreen.scroll[CardListData.active_list].cursor = at;
            } else if ((s32)(count - at) <= 5) {
                CardListScreen.scroll[CardListData.active_list].cursor = 4;
                CardListScreen.scroll[CardListData.active_list].top =
                    at - CardListScreen.scroll[CardListData.active_list].cursor;
            } else {
                CardListScreen.scroll[CardListData.active_list].cursor =
                    CardListScreen.scroll[CardListData.active_list].cursor % 5u;
                CardListScreen.scroll[CardListData.active_list].top =
                    at - CardListScreen.scroll[CardListData.active_list].cursor;
            }
            break;
    }
    GetCardListCard(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen);
    if (CardListData.active_list == 1) {
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
    } else {
        if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
        else ShowFirstListNames();
    }
    DrawCardListCursor();
}

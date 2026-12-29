#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawFirstListPictures(void);
void DrawSecondListPictures(void);
void ShowFirstListNames(void);
void ShowSecondListNames(void);
void ShowCardAtCursor(void);
void SetCardMotion(enum CardMotion motion);

/* goes on in the list at `entry` */
void CloseListScrollBar(u16 entry) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    u16 count = list->group_counts[list->group];
    u32 rows = 5;

    if (CardListScreen.scroll[CardListData.active_list].as_pictures) {
        u16 columns = CARDS_IN_ROW(7, 9, 14, );

        if (entry < columns * 5) {
            CardListScreen.scroll[CardListData.active_list].top = 0;
        } else {
            CardListScreen.scroll[CardListData.active_list].top = entry - (columns * 4 + entry % columns);
        }
        CardListScreen.scroll[CardListData.active_list].cursor =
            entry - CardListScreen.scroll[CardListData.active_list].top;
    } else if (entry < rows) {
        CardListScreen.scroll[CardListData.active_list].top = 0;
        CardListScreen.scroll[CardListData.active_list].cursor = entry;
    } else if (count - entry <= 5) {
        CardListScreen.scroll[CardListData.active_list].cursor = 4;
        CardListScreen.scroll[CardListData.active_list].top =
            entry - CardListScreen.scroll[CardListData.active_list].cursor;
    } else {
        CardListScreen.scroll[CardListData.active_list].cursor =
            CardListScreen.scroll[CardListData.active_list].cursor % 5u;
        CardListScreen.scroll[CardListData.active_list].top =
            entry - CardListScreen.scroll[CardListData.active_list].cursor;
    }
    CardListScreen.mode = LIST_MODE_CARDS;
    if (CardListData.active_list == 1) {
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
    } else {
        if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
        else ShowFirstListNames();
    }
    ShowCardAtCursor();
    SetCardMotion(CARD_MOTION_ENTER);
}

#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* shows rows from the first card of one on, and as few empty places as possible */
void ScrollToFullRows(u16 top, u16 cursor) {
    u16 at = top + cursor;
    u16 count = CardListData.lists[CardListData.active_list]
                    .group_counts[CardListData.lists[CardListData.active_list].group];
    s32 columns = CARDS_IN_ROW(7, 9, 14, );
    s32 shown = columns * 5;

    if (top == 0) return;
    if (count < (u16)shown) {
        top = 0;
        cursor = at;
    } else if (count - top <= shown) {
        count = (count + columns - 1) / columns * columns;
        top = count - shown;
        cursor = at - top;
    } else if ((u16)(top % (u32)columns) != 0) {
        top = top / (u32)columns * columns;
        cursor = at - top;
    }
    CardListScreen.scroll[CardListData.active_list].cursor = cursor;
    CardListScreen.scroll[CardListData.active_list].top = top;
}

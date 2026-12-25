#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"

#define TRACK_HEIGHT 76

void DrawListScrollBar(void) {
    struct CardListHalf *list = &ACTIVE_LIST;
    u16 count = list->group_counts[list->group];
    s32 x = CardListScreen.view == LIST_VIEW_BOTH && CardListData.active_list == 0 ? 112 : 232;
    u16 shown;
    u16 height;
    s32 y;
    s32 i;

    if (!ACTIVE_SCROLL.as_pictures) {
        shown = 5;
    } else {
        if (count % CARDS_IN_ROW(7, 9, 14, ))
            count += CARDS_IN_ROW(7, 9, 14, ) - count % CARDS_IN_ROW(7, 9, 14, );
        shown = CARDS_IN_ROW(35, 45, 70, );
    }
    if (count <= shown) {
        height = TRACK_HEIGHT;
        y = 0;
    } else {
        height = (s32)(shown * TRACK_HEIGHT) / count;
        if (height < 8) height = 8;
        y = (TRACK_HEIGHT - height) * ACTIVE_SCROLL.top / (s32)(count - shown);
    }
    height -= 6;
    AddOamEntry(POSITION(x, y + 29), OBJ_8x8, OBJ_TILE(LIST_TILE_SCROLL_BAR, 2, 1));
    y += 3;
    for (i = 0; i < height / 8; i++) {
        AddOamEntry(POSITION(x, y + 34), OBJ_8x8, OBJ_TILE(LIST_TILE_SCROLL_BAR + 2, 2, 1));
        y += 8;
    }
    height &= 7;
    if (height != 0) {
        AddOamEntry(POSITION(x, y + 34), OBJ_8x8, OBJ_TILE(LIST_TILE_SCROLL_BAR + 10 - height, 2, 1));
        y += height;
    }
    AddOamEntry(POSITION(x, y + 34), OBJ_8x8, OBJ_TILE(LIST_TILE_SCROLL_BAR + 1, 2, 1));
}

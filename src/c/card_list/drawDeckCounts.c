#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawSmallNumber(u32 x, u32 y, u32 value);

void DrawDeckCounts(void) {
    struct CardListData *data = &CardListData;

    if (CardListScreen.no_groups) return;
    switch (data->screen) {
        case LIST_SCREEN_DECK_EDITOR:
        case LIST_SCREEN_SIDE_DECK_EDITOR:
            DrawSmallNumber(108, 3, data->main_count);
            DrawSmallNumber(132, 3, data->fusion_count);
            DrawSmallNumber(156, 3, data->side_count);
            break;
    }
}

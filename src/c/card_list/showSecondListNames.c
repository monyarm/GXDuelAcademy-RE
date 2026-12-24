#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void PlaceSecondListNames(void);

void ShowSecondListNames(void) {
    struct CardListData *data = &CardListData;

    if (data->screen == LIST_SCREEN_DECK_EDITOR || data->screen == LIST_SCREEN_SIDE_DECK_EDITOR) {
        if (data->lists[1].group_counts[data->lists[1].group] == 0) CardListScreen.draw_empty_text(1);
        else {
            CardListScreen.scroll[1].drawing_names = 1;
            CardListScreen.scroll[1].names_drawn = 0;
        }
        PlaceSecondListNames();
    }
}

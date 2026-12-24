#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void PlaceFirstListNames(void);

void ShowFirstListNames(void) {
    if (CardListData.lists[0].group_counts[CardListData.lists[0].group] == 0)
        CardListScreen.draw_empty_text(0);
    else {
        CardListScreen.scroll[0].drawing_names = 1;
        CardListScreen.scroll[0].names_drawn = 0;
    }
    PlaceFirstListNames();
}

#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
void DrawSecondListName(u32 row, struct CardListEntry *entry);
void PlaceSecondListNames(void);
void DrawFirstListName(u32 row, struct CardListEntry *entry);
void PlaceFirstListNames(void);

void DrawListRow(u16 half, u16 row) {
    struct CardListHalf *list = &CardListData.lists[half];

    if (!CardListScreen.scroll[half].drawing_names) {
        struct CardListEntry *entry = &CardListData.lists[half].entries[list->groups[list->group][row]];

        if (half == 1) {
            DrawSecondListName(row, entry);
            PlaceSecondListNames();
        } else {
            DrawFirstListName(row, entry);
            PlaceFirstListNames();
        }
    }
}

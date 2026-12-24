#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
void F_080B30C0(u32 row, struct CardListEntry *entry);
void F_080B2D54(void);
void F_080B304C(u32 row, struct CardListEntry *entry);
void F_080B2BC0(void);

void DrawListRow(u16 half, u16 row) {
    struct CardListHalf *list = &CardListData.lists[half];

    if (!CardListScreen.scroll[half].unk_0_0) {
        struct CardListEntry *entry = &CardListData.lists[half].entries[list->groups[list->group][row]];

        if (half == 1) {
            F_080B30C0(row, entry);
            F_080B2D54();
        } else {
            F_080B304C(row, entry);
            F_080B2BC0();
        }
    }
}

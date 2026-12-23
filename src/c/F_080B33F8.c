#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
void F_080B30C0(u32 row, struct CardListEntry *entry);
void F_080B2D54(void);
void F_080B304C(u32 row, struct CardListEntry *entry);
void F_080B2BC0(void);

/* draws a row of one of the two lists */
void F_080B33F8(u16 half, u16 row) {
    struct CardListHalf *list = &CardListData.unk_0[half];

    if (!CardListScreen.scroll[half].unk_0_0) {
        struct CardListEntry *entry =
            &CardListData.unk_0[half].entries[list->unk_12E8[list->unk_70C0_12][row]];

        if (half == 1) {
            F_080B30C0(row, entry);
            F_080B2D54();
        } else {
            F_080B304C(row, entry);
            F_080B2BC0();
        }
    }
}

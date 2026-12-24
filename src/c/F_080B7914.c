#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 F_080B72F4(void);
void LoadSortIcons(void);
void LoadListButton(u32, u32);

void F_080B7914(void) {
    struct CardListData *data = &CardListData;
    struct CardListHalf *list = &data->unk_0[data->unk_E188_15];

    data->unk_E18C = F_080B72F4();
    CardListScreen.unk_1820_10 = list->unk_70A8[list->unk_70C0_12];
    LoadSortIcons();
    LoadListButton(3, CardListScreen.unk_1820_10);
}

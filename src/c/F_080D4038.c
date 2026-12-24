#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 F_080B72F4(void);
void LoadSortIcons(void);
void LoadListButton(u32, u32);

void F_080D4038(void) {
    struct CardListData *data = &CardListData;
    u32 orders = F_080B72F4();
    u16 *available = &data->unk_E18C;

    *available = orders | MASK_BIT(9) | MASK_BIT(11);
    CardListScreen.unk_1820_10 = data->lists[0].group_orders[data->lists[0].group];
    LoadSortIcons();
    LoadListButton(3, CardListScreen.unk_1820_10);
}

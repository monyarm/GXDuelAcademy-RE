#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 GetSortOrderMask(void);
void LoadSortIcons(void);
void LoadListButton(u32, u32);

void OpenCardListSortBox(void) {
    struct CardListData *data = &CardListData;
    u32 orders = GetSortOrderMask();
    u16 *available = &data->sort_order_mask;

    *available = orders | MASK_BIT(9) | MASK_BIT(11);
    CardListScreen.box_choice = data->lists[0].group_orders[data->lists[0].group];
    LoadSortIcons();
    LoadListButton(3, CardListScreen.box_choice);
}

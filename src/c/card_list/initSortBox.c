#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 F_080B72F4(void);
void LoadSortIcons(void);
void LoadListButton(u32, u32);

void InitSortBox(void) {
    struct CardListData *data = &CardListData;
    struct CardListHalf *list = &data->lists[data->active_list];

    data->sort_order_mask = F_080B72F4();
    CardListScreen.box_choice = list->group_orders[list->group];
    LoadSortIcons();
    LoadListButton(3, CardListScreen.box_choice);
}

#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u32 GetPreviousSortOrder(void) {
    struct CardListData *data = &CardListData;
    s32 i;

    for (i = 1; i < SORT_ORDERS; i++) {
        u16 order = (CardListScreen.box_choice - i + SORT_ORDERS) % SORT_ORDERS;

        if HAS_BIT (data->sort_order_mask, order) return order;
    }
    return CardListScreen.box_choice;
}

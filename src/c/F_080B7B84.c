#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* the next of the 12 orders the list can take, from the current one on */
u32 F_080B7B84(void) {
    struct CardListData *data = &CardListData;
    s32 i;

    for (i = 1; i < 12; i++) {
        u16 order = (CardListScreen.unk_1820_10 + i) % 12;

        if ((data->unk_E18C >> order) & 1) return order;
    }
    return CardListScreen.unk_1820_10;
}

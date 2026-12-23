#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080AD4B8(u32 x, u32 y, u32 value);

void F_080B8634(void) {
    struct CardListData *data = &CardListData;

    if (CardListScreen.unk_180C_0) return;
    switch (data->unk_E188_11) {
        case 1:
        case 3:
            F_080AD4B8(108, 3, data->unk_E194);
            F_080AD4B8(132, 3, data->unk_E196);
            F_080AD4B8(156, 3, data->unk_E195);
            break;
    }
}

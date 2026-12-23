#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B2D54(void);

void F_080B31B4(void) {
    struct CardListData *data = &CardListData;

    if (data->unk_E188_11 == 1 || data->unk_E188_11 == 3) {
        if (data->unk_0[1].unk_12C0[data->unk_0[1].unk_70C0_12] == 0) CardListScreen.unk_1814(1);
        else {
            CardListScreen.scroll[1].unk_0_0 = 1;
            CardListScreen.scroll[1].unk_0_1 = 0;
        }
        F_080B2D54();
    }
}

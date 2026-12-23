#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawSmallNumber(u32 x, u32 y, u32 value);

void F_080B8634(void) {
    struct CardListData *data = &CardListData;

    if (CardListScreen.unk_180C_0) return;
    switch (data->unk_E188_11) {
        case 1:
        case 3:
            DrawSmallNumber(108, 3, data->unk_E194);
            DrawSmallNumber(132, 3, data->unk_E196);
            DrawSmallNumber(156, 3, data->unk_E195);
            break;
    }
}

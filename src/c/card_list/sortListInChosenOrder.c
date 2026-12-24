#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void LoadListButton(u32, u32);
void PlaySfx(u32);

s32 SortListInChosenOrder(u16 order) {
    if ((CardListData.unk_E18C >> order) & 1) {
        if (CardListScreen.unk_1820_10 != order) {
            CardListScreen.unk_1820_10 = order;
            LoadListButton(3, CardListScreen.unk_1820_10);
            PlaySfx(0);
        }
        return 1;
    }
    return 0;
}

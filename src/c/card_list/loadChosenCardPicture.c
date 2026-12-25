#include "global.h"
#include "structs/CardListData.h"

extern u8 CardListData__u8[] asm("CardListData");
void LoadChosenCardPicture(s32 *a0) {
    if ((120 & CardListData__u8[57737]) == 40) {
        DuelCardDisplayCheck(a0);
    } else {
        LoadCardDisplayToVram((u32)(*a0 << 21) >> 21);
    }
}

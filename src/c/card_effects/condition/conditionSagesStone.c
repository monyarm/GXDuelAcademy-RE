#include "global.h"
#include "card_ids.h"

s32 ConditionSagesStone(u8 *a0, u32 a1) {
    s32 v0;
    if (ShowConfirmationPrompt(CARD_DARK_MAGICIAN_GIRL, 255, (u16)(1 << ((u32)(*a0 << 31) >> 31)), 1, 14,
                               1) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)ConditionGraveyardHasMonster(a0, a1);
    }
    return v0;
}

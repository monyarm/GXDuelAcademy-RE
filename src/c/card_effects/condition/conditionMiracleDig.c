#include "global.h"
#include "card_ids.h"

s32 ConditionMiracleDig(u8 *a0) {
    if (ConditionSendToGraveyard() != 0) {
        if ((s32)F_0805AEB0((u32)(*a0 << 31) >> 31, CARD_MIRACLE_DIG, 0) > 4) return 1;
    }
    return 0;
}

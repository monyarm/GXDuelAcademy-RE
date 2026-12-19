#include "global.h"
#include "card_ids.h"

s32 ConditionRayOfHope(u8 *a0) {
    if ((s32)F_0805AEB0((u32)(*a0 << 31) >> 31, CARD_RAY_OF_HOPE, 0) <= 1) {
        return 0;
    } else {
        return 1;
    }
}

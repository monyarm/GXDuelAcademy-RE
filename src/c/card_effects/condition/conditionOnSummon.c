#include "global.h"

// name: low confidence, shared by #5935; Decayed Commander; Don Turtle; Marauding Captain; Metal Reflect Slime; Red Gadget - Stronghold

s32 ConditionOnSummon(u8 *a0, u32 a1) {
    s32 v0;
    s32 v1;
    v0 = *a0;
    if (CountEmptyFieldSlots((u32)(v0 << 31) >> 31, v0) != 0) {
        v1 = (u16)ConditionTokenSummon(a0, a1);
    } else {
        v1 = 0;
    }
    return v1;
}

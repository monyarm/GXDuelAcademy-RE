#include "global.h"

s32 ConditionRockBombardment(u32 a0, u32 a1) {
    s32 v0;
    if (ConditionSendToGraveyard(a0, a1) != 0) {
        v0 = (u16)ConditionDeckHasMatch(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

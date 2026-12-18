#include "global.h"

// name: low confidence, shared by A Feather of the Phoenix; Monster Reincarnation

s32 ConditionDiscardAndGraveyard(u32 a0, u32 a1) {
    s32 v0;
    if (ConditionHandNotEmpty(a0, a1) == 0) {
        v0 = 0;
    } else {
        v0 = (u16)ConditionDeckHasMatch(a0, a1);
    }
    return v0;
}

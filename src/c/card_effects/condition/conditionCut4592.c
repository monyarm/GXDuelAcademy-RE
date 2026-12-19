#include "global.h"

s32 ConditionCut4592(void) {
    s32 v0;
    if ((s32)ShowConfirmationPrompt(0, 255, 3, 132 << 3, 13, 0) > 1) {
        v0 = 1;
    } else {
        v0 = 0;
    }
    return v0;
}

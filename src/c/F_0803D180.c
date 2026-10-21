#include "global.h"

s32 F_0803D180(u8 *a0) {
    s32 v0;
    if ((8 & a0[2]) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32818;
        } else {
            v0 = 50;
        }
        DrawDialogueNumber(v0, 1, 0);
    }
    return 0;
}

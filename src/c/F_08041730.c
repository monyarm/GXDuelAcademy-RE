#include "global.h"

s32 F_08041730(u8 *a0) {
    s32 v0;
    if ((8 & a0[2]) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32813;
        } else {
            v0 = 45;
        }
        DrawDialogueNumber(v0, 1, 1);
    }
    return 0;
}

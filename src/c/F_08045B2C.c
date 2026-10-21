#include "global.h"

s32 F_08045B2C(u8 *a0) {
    s32 v0;
    if ((8 & a0[2]) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32816;
        } else {
            v0 = 48;
        }
        DrawDialogueNumber(v0, 1, 0);
    }
    return 0;
}

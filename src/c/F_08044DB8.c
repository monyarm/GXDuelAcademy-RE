#include "global.h"

s32 F_08044DB8(u8 *a0) {
    s32 v0;
    if ((8 & a0[2]) == 0) {
        if ((1 & *a0) != 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, 5267, 1);
    }
    return 0;
}

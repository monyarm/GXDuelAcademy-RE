#include "global.h"

s32 F_08046BC4(u8 *a0) {
    s32 v0;
    if ((1 & *a0) != 0) {
        v0 = 32822;
    } else {
        v0 = 54;
    }
    DrawDialogueNumber(v0, 5535, 1);
    return 0;
}

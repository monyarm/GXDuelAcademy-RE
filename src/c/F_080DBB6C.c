#include "global.h"

s32 F_080DBB6C(void) {
    F_080E6E10();
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}

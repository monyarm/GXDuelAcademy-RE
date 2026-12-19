#include "global.h"

s32 F_0809A978(void) {
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}

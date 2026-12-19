#include "global.h"

s32 F_080CAE18(void) {
    REG_DISPCNT = 0;
    BgResetOffsets();
    return 1;
}

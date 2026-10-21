#include "global.h"

s32 F_080A4374(void) {
    REG_BG2CNT = 65407 & REG_BG2CNT;
    REG_DISPCNT = REG_DISPCNT | 128 << 3;
    return 1;
}

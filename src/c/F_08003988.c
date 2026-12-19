#include "global.h"

extern u8 SaveData;

s32 F_08003988(void) {
    REG_DISPCNT |= 0x1F00;
    return (u16)F_080E2634(((u32)(SaveData << 27) >> 30) + 1);
}

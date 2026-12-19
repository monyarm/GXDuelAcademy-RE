#include "global.h"
#include "structs/SaveData.h"

s32 F_08003988(void) {
    REG_DISPCNT |= 0x1F00;
    return (u16)F_080E2634(SaveData.unk_0_3 + 1);
}

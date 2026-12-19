#include "global.h"
#include "structs/SaveData.h"

s32 F_080C4454(void) {
    REG_DISPCNT = 65023 & REG_DISPCNT;
    FastClearMemory((u32)&OAM, 128 << 3, (u32)&REG_DISPCNT);
    if (F_080E25BC(SAVE_OPTION_0_3 + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}

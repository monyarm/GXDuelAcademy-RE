#include "global.h"
#include "structs/SaveData.h"

s32 F_080E8334(void) {
    s32 v0;
    if (F_080E25BC(SAVE_OPTION_0_3 + 1) == 0) {
        v0 = 0;
    } else {
        REG_DISPCNT = 0;
        v0 = 1;
    }
    return v0;
}

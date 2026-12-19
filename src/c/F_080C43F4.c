#include "global.h"
#include "structs/SaveData.h"

s32 F_080C43F4(void) {
    volatile u16 *v0;
    s32 v1;
    if (F_080E2634(SAVE_OPTION_0_3 + 1) == 0) {
        v1 = 0;
    } else {
        REG_BLDCNT = 5186;
        REG_BLDALPHA = 2056;
        v0 = (u16 *)&REG_DISPCNT;
        *v0 = *v0 | 128 << 2;
        v1 = 1;
    }
    return v1;
}

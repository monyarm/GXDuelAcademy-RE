#include "global.h"
#include "structs/SaveData.h"

s32 F_080A88FC(void) {
    s32 v0;
    if (F_080E2634(SAVE_OPTION_0_3 + 1) == 0) {
        v0 = 0;
    } else {
        REG_BLDCNT = 253 << 6;
        REG_BLDALPHA = 1546;
        v0 = 1;
    }
    return v0;
}

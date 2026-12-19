#include "global.h"
#include "structs/SaveData.h"

s32 F_0808CBF4(void) {
    volatile u16 *v0;
    s32 v1;
    F_0808BE1C();
    if (F_080E2634(SAVE_OPTION_0_3 + 1) == 0) {
        v1 = 0;
    } else {
        REG_BLDCNT = 217;
        REG_BLDY = 8;
        v0 = (u16 *)&REG_DISPCNT;
        *v0 = *v0 | 224 << 8;
        v1 = 1;
    }
    return v1;
}

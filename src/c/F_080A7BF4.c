#include "global.h"
#include "structs/SysState.h"

s32 F_080A7BF4(void) {
    u8 *v0;
    s32 v1;
    s32 w0;
    w0 = 238 << 1;
    v0 = (u8 *)*(s32 *)((u32)&SysState + w0);
    switch (v0[17]) {
        case 0:
            v1 = F_080A6B24();
            break;
        case 1:
            v1 = GetPercentRoundedUp();
            break;
        default:
            v1 = 0;
    }
    return v1;
}

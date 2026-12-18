#include "global.h"
#include "structs/SysState.h"


s32 F_080A4B48(u32 a0) {
    s32 v0;
    s32 v1;
    s32 w0;
    s32 w1;
    w0 = 238 << 1;
    w1 = (238 << 1) + 132;
    v0 = *(u16 *)(*(s32 *)((u32)&SysState + w0) + w1);
    v1 = BiosDiv(240 - v0 * 40, v0 + 1, v0 * 40);
    return v1 + (v1 + 40) * a0;
}

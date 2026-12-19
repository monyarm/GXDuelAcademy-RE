#include "global.h"
#include "structs/SysState.h"

s32 F_080BD358(void) {
    s32 *v0;
    s32 w0;
    w0 = 228 << 1;
    v0 = (s32 *)*(s32 *)((u32)&SysState + w0);
    if (v0 != 0) {
        if ((1 & *(u8 *)(s32 *)((u8 *)v0 + (204 << 1))) == 0)
            *(u8 *)(s32 *)((u8 *)v0 + (204 << 1)) = 1 | *(u8 *)(s32 *)((u8 *)v0 + (204 << 1));
        if (v0[1] == 0) v0[1] = 1;
    }
    return 1;
}

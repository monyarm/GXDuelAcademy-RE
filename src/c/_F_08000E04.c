#include "global.h"
#include "structs/SysState.h"

s32 F_08000E04(void) {
    u8 *p = (u8 *)SysState.unk_1D8;
    if ((u32)(p[24] << 28) >> 28 > 2) return p[7] + 1;
    return 0;
}

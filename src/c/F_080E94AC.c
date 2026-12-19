#include "global.h"
#include "structs/SysState.h"

extern u8 BaseMemoryAddr;

extern u16 SysState__u16[] asm("SysState");
s32 F_080E94AC(void) {
    s32 v0;
    if (F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v0 = 0;
    } else {
        SysState__u16[249] = 255 << 6 | SysState__u16[249];
        v0 = 1;
    }
    return v0;
}

#include "global.h"
#include "structs/SysState.h"


void F_080C1F54(void) {
    u16 *v0;
    s32 w0;
    w0 = 230 << 1;
    v0 = (u16 *)*(s32 *)((u32)&SysState + w0);
    F_08002024(0, 6815808);
    *(v0 + 90) = 3;
}

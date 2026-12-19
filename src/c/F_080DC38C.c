#include "global.h"
#include "structs/SysState.h"

struct Elem0
{
    s32 field_0;
    u8 _pad0[12];
};
void F_080DC38C(void) {
    struct Elem0 *v0;
    s32 w0;
    F_080DC120();
    w0 = 224 << 1;
    v0 = (struct Elem0 *)*(s32 *)((u32)&SysState + w0);
    if (v0[131].field_0 != 0) CallFunctionBxR0(v0[131].field_0, 131 << 4);
    *(vu32 *)&REG_TM2CNT_L = 12844692; /* TM2CNT_L and _H in one store */
    return;
}

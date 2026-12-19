#include "global.h"
#include "structs/DuelFieldState.h"

extern u8 BaseMemoryAddr;

s32 F_08091D4C(u8 a0, u8 a1) {
    s32 v0;
    u8 *p0;
    p0 = (u8 *)&DuelFieldState;
    p0[149] = a0;
    p0[150] = a1;
    if (BIT(BaseMemoryAddr, 6) != 0) {
        v0 = F_08091AB0(a0, a1);
    } else {
        v0 = F_08090EC4(a0, a1);
    }
    return v0;
}

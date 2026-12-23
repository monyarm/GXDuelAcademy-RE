#include "global.h"
#include "structs/Duelist.h"

void RequestRandomDiscard(u32 a0, u16 a1, u32 a2) {
    u16 *p0;
    p0 = (u16 *)&Duelist;
    if ((((s32 *)&Duelist)[5520] & 258560) == 200 << 6) {
        p0[11043] = p0[11043] + a2;
    } else {
        SetTargetSelectRequest(a0, 3, a1, (u16)a2);
    }
}

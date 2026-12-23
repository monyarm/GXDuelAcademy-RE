#include "global.h"
#include "structs/Duelist.h"

void RequestRandomBanishFromHand(u32 a0, u32 a1) {
    u16 *p0;
    p0 = (u16 *)&Duelist;
    if ((((s32 *)&Duelist)[5520] & 258560) == 164 << 7) {
        p0[11043] = p0[11043] + a1;
    } else {
        SetTargetSelectRequest(a0, 5, 0, (u16)a1);
    }
}

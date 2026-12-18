#include "global.h"
#include "structs/PlayerDuelData.h"

void F_08026B28(u32 a0, u32 a1) {
    u16 *p0;
    p0 = (u16 *)&PlayerDuelData;
    if ((((s32 *)&PlayerDuelData)[5520] & 258560) == 164 << 7) {
        p0[11043] = p0[11043] + a1;
    } else {
        F_08026970(a0, 5, 0, (u16)a1);
    }
}

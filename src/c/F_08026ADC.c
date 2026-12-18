#include "global.h"
#include "structs/PlayerDuelData.h"

void F_08026ADC(u32 a0, u16 a1, u32 a2) {
    u16 *p0;
    p0 = (u16 *)&PlayerDuelData;
    if ((((s32 *)&PlayerDuelData)[5520] & 258560) == 200 << 6) {
        p0[11043] = p0[11043] + a2;
    } else {
        F_08026970(a0, 3, a1, (u16)a2);
    }
}

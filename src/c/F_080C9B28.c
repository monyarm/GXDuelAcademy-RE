#include "global.h"
#include "structs/TimedDuelScreen.h"

struct Off0
{
    u8 _pad0[12];
    u8 m12;
};
void F_080C9B28(void) {
    s32 v0;
    v0 = (u32)(((struct Off0 *)&TimedDuelScreen)->m12 << 26) >> 28;
    switch (v0) {
        case 0:
        case 5:
            F_080C9A50(0);
            return;
        case 1:
            F_080C9A50(1);
            return;
        case 4:
            F_080C9AB4(1);
            return;
        default:
            return;
    }
}

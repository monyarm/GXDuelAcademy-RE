#include "global.h"
#include "structs/TimedDuelScreen.h"

struct Off0
{
    u8 _pad0[27];
    u8 m27;
};
void F_080EB120(void) {
    s32 v0;
    v0 = (u32)(((struct Off0 *)&TimedDuelScreen)->m27 << 25) >> 28;
    switch (v0) {
        case 0:
        case 5:
            F_080EAFB0(0);
            return;
        case 1:
            F_080EAFB0(1);
            return;
        case 4:
            F_080EB064(1);
            return;
        default:
            return;
    }
}

#include "global.h"
#include "structs/DuelFieldState.h"

struct Off0
{
    u8 _pad0[3];
    u8 m3;
};
void F_08099340(void) {
    s32 v0;
    BgResetOffsets();
    v0 = (u32)(((struct Off0 *)&DuelFieldState)->m3 << 29) >> 30;
    switch (v0) {
        case 0:
            F_0807CA38();
            break;
        case 1:
            F_0807AACC();
            break;
        case 2:
            F_0807F1C8();
            break;
    }
    return;
}

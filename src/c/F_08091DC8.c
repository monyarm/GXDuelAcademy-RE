#include "global.h"
#include "structs/DuelFieldState.h"

struct Off0
{
    u8 _pad0[3];
    u8 m3;
};
void F_08091DC8(u8 a0, u8 a1, u8 a2) {
    s32 v0;
    v0 = (u32)(((struct Off0 *)&DuelFieldState)->m3 << 29) >> 30;
    switch (v0) {
        case 0:
            F_0807CCE0(a0, a1, a2, a0);
            break;
        case 1:
            F_0807AD7C(a0, a1, a2, a0);
            break;
        case 2:
            F_0807F6D0(a0, a1, a2, a0);
            break;
    }
    return;
}

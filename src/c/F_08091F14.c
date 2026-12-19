#include "global.h"
#include "structs/DuelFieldState.h"

extern u32 UnkRam_02028240;

struct Off0
{
    u8 _pad0[3];
    u8 m3;
};
struct Off1
{
    u8 _pad0[2];
    u16 m2;
};
void F_08091F14(void) {
    s32 v0;
    v0 = (u32)(((struct Off0 *)&DuelFieldState)->m3 << 29) >> 30;
    switch (v0) {
        case 0:
            F_0807EEC4(0);
            F_0807EEC4(1);
            break;
        case 1:
            F_0807C78C(0);
            F_0807C78C(1);
            break;
        case 2:
            if (((struct Off1 *)&UnkRam_02028240)->m2 > 48) F_080819E0(0);
            if (((struct Off1 *)&UnkRam_02028240)->m2 <= 47) F_080819E0(1);
            break;
    }
    return;
}

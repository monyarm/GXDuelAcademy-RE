#include "global.h"
s32 EffectRockBombardment(u8 *a0) {
    s32 v0;
    s32 v1;
    if ((8 & a0[2]) == 0) {
        u32 player = (u32)(*a0 << 31) >> 31;
        v0 = 1;
        InflictDamage(v0 - player, 250 << 1);
        if ((v0 & *a0) != 0) {
            v1 = 32804;
        } else {
            v1 = 36;
        }
        QueueAction(v1);
    }
    return 0;
}

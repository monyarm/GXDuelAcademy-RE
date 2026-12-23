#include "global.h"
#include "structs/SaveData.h"

extern u32 CardTrade;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
};
s32 F_080C7FD4(void) {
    s32 v0;
    if (((struct Off0 *)&CardTrade)->m1 != 0) {
        F_080C6EF8(((struct Off0 *)&CardTrade)->m1);
        v0 = (u16)FadeIn(SAVE_ANIMATION_SPEED + 1);
    } else {
        F_080C7AA4(0);
        ((struct Off0 *)&CardTrade)->m1 = ((struct Off0 *)&CardTrade)->m1 + 1;
        v0 = 0;
    }
    return v0;
}

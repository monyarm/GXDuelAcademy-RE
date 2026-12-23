#include "global.h"
#include "structs/SaveData.h"

extern u32 StudentRankingScreen;

struct Off0
{
    u8 _pad0[1];
    u8 m1;
};
s32 F_080CAABC(void) {
    s32 v0;
    F_080CA2F8();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 0) {
        v0 = 0;
    } else {
        ((struct Off0 *)&StudentRankingScreen)->m1 = ((struct Off0 *)&StudentRankingScreen)->m1 + 1;
        v0 = 1;
    }
    return v0;
}

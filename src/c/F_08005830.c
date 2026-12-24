#include "global.h"
#include "structs/DuelState.h"

s32 F_08005830(void) {
    s32 v0;
    v0 = 0;
    if ((u32)(*(u8 *)&DuelState << 28) >> 28 != 6) v0 = (u16)F_08026250();
    F_0800624C();
    if (v0 != 0) {
        if (F_08005604() << 16 != 0) FadeOutAfterDuel();
    }
    return v0;
}

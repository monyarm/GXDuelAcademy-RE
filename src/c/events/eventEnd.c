#include "global.h"
#include "game/random.h"
#include "flags.h"

u16 GetFlag(Flag16 flag);
s32 EventEnd(s32 unused1, s32 unused2) {
    if ((u16)GetFlag(FLAG_REFUSED_CHAZZ) == 1) {
        if (!GetFlag(FLAG_CHAZZ_IS_ANGRY)) {
            if (RANDOM(3) == 0) {
                SetFlag(FLAG_CHAZZ_IS_ANGRY);
            } else {
                ClearFlag(FLAG_CHAZZ_IS_ANGRY);
            }
        }
        ClearFlag(FLAG_REFUSED_CHAZZ);
    }
    return 1;
}

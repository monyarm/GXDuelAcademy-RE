#include "global.h"
#include "structs/SoundDriver.h"

void F_080F11B4(s32 a0, u32 a1) {
    StartSfx(a0);
    SoundDriver.unk_388 = a1 & 3;
}

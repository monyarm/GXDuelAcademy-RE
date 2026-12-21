#include "global.h"
#include "structs/SoundDriver.h"

void F_080F1270(s32 a0, u32 a1, s32 a2, u32 a3) {
    StartSfx(a0);
    SoundDriver.unk_387 = a1;
    SoundDriver.unk_388 = a3 & 3;
    F_080F1200(a2);
}

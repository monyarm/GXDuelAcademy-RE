#include "global.h"
#include "structs/SoundDriver.h"

void F_080F10E4(s32 a0, u32 a1) {
    StartSfx();
    SoundDriver.unk_387 = a1;
}

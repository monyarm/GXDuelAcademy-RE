#include "global.h"
#include "structs/SoundDriver.h"

void F_080F1040(s32 a0, u32 a1) {
    StartSfx();
    SoundDriver.unk_0 = a1;
}

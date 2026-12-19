#include "global.h"
#include "structs/SoundDriver.h"

void F_080F1104(s32 a0, u32 a1, u32 a2) {
    StartSfx();
    SoundDriver.unk_387 = a1;
    SoundDriver.unk_36E = a2;
}

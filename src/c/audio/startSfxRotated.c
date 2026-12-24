#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxRotated(s32 a0, u32 a1) {
    StartSfx(a0);
    SoundDriver.sfx_rotation = a1 & 3;
}

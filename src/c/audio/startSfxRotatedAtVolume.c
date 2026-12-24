#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxRotatedAtVolume(s32 a0, u32 a1, u32 a2) {
    StartSfx(a0);
    SoundDriver.sfx_volume = a2;
    SoundDriver.sfx_rotation = a1 & 3;
}

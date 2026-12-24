#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxAtVolumeAndPitch(s32 a0, u32 a1, u32 a2) {
    StartSfx();
    SoundDriver.sfx_volume = a1;
    SoundDriver.sfx_pitch = a2;
}

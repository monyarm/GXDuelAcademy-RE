#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxAtVolumeAndPitch(s32 sound, u32 volume, u32 pitch) {
    StartSfx();
    SoundDriver.sfx_volume = volume;
    SoundDriver.sfx_pitch = pitch;
}

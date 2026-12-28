#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxRotatedAtVolume(s32 sound, u32 rotation, u32 volume) {
    StartSfx(sound);
    SoundDriver.sfx_volume = volume;
    SoundDriver.sfx_rotation = rotation & 3;
}

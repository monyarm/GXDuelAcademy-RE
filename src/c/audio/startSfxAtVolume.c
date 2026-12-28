#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxAtVolume(s32 sound, u32 volume) {
    StartSfx();
    SoundDriver.sfx_volume = volume;
}

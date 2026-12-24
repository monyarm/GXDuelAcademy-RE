#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxAtVolume(s32 a0, u32 a1) {
    StartSfx();
    SoundDriver.sfx_volume = a1;
}

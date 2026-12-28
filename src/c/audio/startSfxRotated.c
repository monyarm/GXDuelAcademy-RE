#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxRotated(s32 sound, u32 rotation) {
    StartSfx(sound);
    SoundDriver.sfx_rotation = rotation & 3;
}

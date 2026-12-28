#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxWith(s32 sound, u32 volume, s32 pan, u32 rotation) {
    StartSfx(sound);
    SoundDriver.sfx_volume = volume;
    SoundDriver.sfx_rotation = rotation & 3;
    SetRequestedSfxPan(pan);
}

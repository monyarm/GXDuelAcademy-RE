#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxWith(s32 a0, u32 a1, s32 a2, u32 a3) {
    StartSfx(a0);
    SoundDriver.sfx_volume = a1;
    SoundDriver.sfx_rotation = a3 & 3;
    SetRequestedSfxPan(a2);
}

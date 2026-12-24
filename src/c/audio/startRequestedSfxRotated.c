#include "global.h"
#include "structs/SoundDriver.h"

void StartRequestedSfxRotated(u32 a0) {
    SoundDriver.sfx_rotation = a0 & 3;
    StartRequestedSfx();
}

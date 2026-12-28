#include "global.h"
#include "structs/SoundDriver.h"

void StartRequestedSfxRotated(u32 rotation) {
    SoundDriver.sfx_rotation = rotation & 3;
    StartRequestedSfx();
}

#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxWithData(s32 a0, u32 a1) {
    StartSfx();
    SoundDriver.sfx_data = a1;
}

#include "global.h"
#include "structs/SoundDriver.h"

void StartSfxWithData(s32 sound, u32 data) {
    StartSfx();
    SoundDriver.sfx_data = data;
}

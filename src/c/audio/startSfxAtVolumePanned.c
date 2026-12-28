#include "global.h"

void StartSfxAtVolumePanned(s32 sound, s32 volume, u32 pan) {
    StartSfxAtVolume();
    SetRequestedSfxPan(pan);
}

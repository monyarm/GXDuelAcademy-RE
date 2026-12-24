#include "global.h"

void StartSfxAtVolumePanned(s32 a0, s32 a1, u32 a2) {
    StartSfxAtVolume();
    SetRequestedSfxPan(a2);
}

#include "global.h"

void StartSfxPanned(s32 sound, u32 pan) {
    StartSfx();
    SetRequestedSfxPan(pan);
}

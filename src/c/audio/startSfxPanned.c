#include "global.h"

void StartSfxPanned(s32 a0, u32 a1) {
    StartSfx();
    SetRequestedSfxPan(a1);
}

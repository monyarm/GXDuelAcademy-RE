#include "global.h"

void SetSfxVolumeAndPan(u32 a0, u32 a1, u32 a2) {
    SetPcmSfxPan(a0, a2);
    SetSfxVolume(a0, a1);
}

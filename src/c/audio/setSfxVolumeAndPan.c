#include "global.h"

void SetSfxVolumeAndPan(u32 sound, u32 volume, u32 pan) {
    SetPcmSfxPan(sound, pan);
    SetSfxVolume(sound, volume);
}

// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* 0 (left) to 127 (right) */
void SetRequestedSfxPan(s32 pan) {
    if (pan <= 63) {
        SoundDriver.sfx_volume_right = pan;
        SoundDriver.sfx_volume_left = 63;
    } else {
        SoundDriver.sfx_volume_right = 63;
        SoundDriver.sfx_volume_left = 127 - pan;
    }
}

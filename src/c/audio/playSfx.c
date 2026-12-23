#include "global.h"
#include "structs/SysState.h"

void StartSfx(u32 sound);

/* one sound effect a frame */
void PlaySfx(u32 sound) {
    if (SysState.unk_200 != SysState.frame_count) {
        SysState.unk_200 = SysState.frame_count;
        StartSfx(sound);
    }
}

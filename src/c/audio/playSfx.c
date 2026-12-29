#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"

void StartSfx(u32 sound);

/* one sound effect a frame */
void PlaySfx(enum Sound sound) {
    if (SysState.last_sfx_frame != SysState.frame_count) {
        SysState.last_sfx_frame = SysState.frame_count;
        StartSfx(sound);
    }
}

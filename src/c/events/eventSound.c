#include "global.h"
#include "audio_ids.h"

extern u16 sound_sfx_index[SOUND_COUNT + 1];

void StopSfx(void);
void PlaySfx(s32);

s32 EventSound(u8 *a0) {
    u8 v = a0[0];
    if (v == 0) StopSfx();
    else PlaySfx(sound_sfx_index[v]);
    return 1;
}

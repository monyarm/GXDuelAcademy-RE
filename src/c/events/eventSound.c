#include "global.h"
#include "audio_ids.h"

extern u16 sound_sfx_index[SOUND_COUNT + 1];

void StopSfx(void);
void PlaySfx(enum Sound);

s32 EventSound(u8 *args) {
    u8 index = args[0];
    if (index == 0) StopSfx();
    else PlaySfx(sound_sfx_index[index]);
    return 1;
}

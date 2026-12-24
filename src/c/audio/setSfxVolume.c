// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* 0..16; negative: 15 */
void SetSfxVolume(s32 sound, s32 volume) {
    struct SfxSlot *slot;
    s32 i;

    if (volume < 0) volume = 15;
    if (volume > 16) volume = 16;
    slot = SfxSlots;
    /* probable bug: there are only 8 slots */
    for (i = 0; i < 16; i++) {
        if (slot->flags & SFX_PLAYING && slot->sound == sound) slot->volume = volume;
        slot++;
    }
}

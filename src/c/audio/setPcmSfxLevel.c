// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* to `share` of the level, both of 16 */
s32 SetPcmSfxLevel(s32 sound, s32 share, s32 level) {
    struct SfxSlot *slot;
    s32 i, attenuation = 16 - (level * share >> 4);

    /* probable bug: only 4 slots are left there */
    for (slot = &SfxSlots[PCM_SFX_SLOT], i = 0; i < 8; slot++, i++)
        if (slot->flags & SFX_PLAYING && slot->sound == sound) slot->attenuation = attenuation;
    return attenuation;
}

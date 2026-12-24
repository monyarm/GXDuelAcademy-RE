// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* to the share `a` of the level `b`, both of 16 */
s32 SetPcmSfxLevel(s32 sound, s32 a, s32 b) {
    struct SfxSlot *slot;
    s32 i, attenuation = 16 - (b * a >> 4);

    /* probable bug: only 4 slots are left there */
    for (slot = &SfxSlots[PCM_SFX_SLOT], i = 0; i < 8; slot++, i++)
        if (slot->flags & SFX_PLAYING && slot->sound == sound) slot->attenuation = attenuation;
    return attenuation;
}

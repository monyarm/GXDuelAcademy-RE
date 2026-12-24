#include "global.h"
#include "structs/SoundDriver.h"

/* `slot`: of the PCM ones, or bit 7 with any slot's number */
void StopSfxInSlot(s32 sound, u32 slot) {
    struct SfxSlot *p;

    if (slot & 0x80) slot = (slot & 15) - PCM_SFX_SLOT;
    p = &SfxSlots[PCM_SFX_SLOT + slot];
    if (p->flags & SFX_PLAYING && p->sound == sound) p->flags |= SFX_STOPPING;
}

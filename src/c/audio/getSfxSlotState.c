// compiler: agbcc
#include "global.h"
#include "structs/SfxSlot.h"
#include "structs/SoundDriver.h"

/* the same for one slot: of the PCM ones, or bit 7 with any slot's number */
s32 GetSfxSlotState(s32 sound, s32 slot) {
    struct SfxSlot *p;

    if (slot & 0x80) slot = (slot & 15) - PCM_SFX_SLOT;
    p = &SfxSlots[PCM_SFX_SLOT + slot];
    if (sound < 0) {
        if (p->flags & SFX_PLAYING) return 1;
        return 0;
    }
    if (p->flags & SFX_PLAYING && p->sound == sound) return 1;
    if (SoundDriver.requested_sfx == sound) return 2;
    return 0;
}

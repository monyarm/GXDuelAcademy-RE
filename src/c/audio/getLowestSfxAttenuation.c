// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* of the sounds that play, 16 when there is none */
s32 GetLowestSfxAttenuation(void) {
    struct SfxSlot *slot;
    s32 lowest = 16;
    s32 i = SFX_SLOT_COUNT - 1;

    slot = &SfxSlots[SFX_SLOT_COUNT - 1];
    do {
        if (slot->flags & SFX_PLAYING) {
            if (slot->attenuation < lowest) lowest = slot->attenuation;
        }
        slot--;
        i--;
    } while (i >= 0);
    return lowest;
}

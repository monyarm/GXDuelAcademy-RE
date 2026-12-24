#include "global.h"
#include "structs/SoundDriver.h"

void StopOneSfx(s32 sound) {
    struct SfxSlot *slot = SfxSlots;
    s32 i = SFX_SLOT_COUNT;

    do {
        if (slot->flags & SFX_PLAYING && slot->sound == sound) slot->flags |= SFX_STOPPING;
        slot++;
        i--;
    } while (i != 0);
}

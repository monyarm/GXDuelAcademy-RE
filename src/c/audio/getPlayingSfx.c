// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* the first one; -1 when none plays */
s32 GetPlayingSfx(void) {
    struct SfxSlot *slot = SfxSlots;
    s32 i = SFX_SLOT_COUNT;

    do {
        if (slot->flags & SFX_PLAYING) return slot->sound;
        slot++;
    } while (--i != 0);
    return -1;
}

// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void ReleaseAllSfx(void) {
    struct SfxSlot *slot = SfxSlots;
    s32 i;

    for (i = SFX_SLOT_COUNT; i; i--) {
        if (slot->flags & SFX_PLAYING) {
            slot->flags |= 4;
            if (slot->flags & 1) {
                slot->unk_C = 1;
                slot->flags &= ~1;
            }
        }
        slot++;
    }
}

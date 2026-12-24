// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* ends the wait the sound is in */
void ReleaseSfx(s32 sound) {
    struct SfxSlot *slot = SfxSlots;
    s32 i;

    for (i = SFX_SLOT_COUNT; i; i--) {
        if (slot->flags & SFX_PLAYING && slot->sound == sound) {
            slot->flags |= 4;
            if (slot->flags & 1) {
                slot->unk_C = 1;
                slot->flags &= ~1;
            }
        }
        slot++;
    }
}

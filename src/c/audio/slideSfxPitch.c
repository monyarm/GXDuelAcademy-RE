// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* SoundDriver from its slots on */
struct SfxState
{
    struct SfxSlot slots[SFX_SLOT_COUNT];
    u16 flags;
    u16 requested_song;
    s16 requested_sfx;
};

/* by `shift` in `frames`; 1 when the sound plays */
s32 SlideSfxPitch(s32 sound, s32 shift, s32 frames) {
    struct SfxSlot *slot = SfxSlots;
    s32 i;

    if (((struct SfxState *)slot)->requested_sfx == sound) StartRequestedSfx();
    i = SFX_SLOT_COUNT;
    do {
        if (slot->flags & SFX_PLAYING && slot->sound == sound) {
            slot->target_pitch = slot->pitch + shift;
            slot->pitch_step = Div(shift, frames);
            return 1;
        }
        slot++;
    } while (--i != 0);
    return 0;
}

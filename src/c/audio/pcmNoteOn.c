#include "global.h"

void PcmNoteOn(u8 *voice, u32 sample_id, u32 volume, u32 volume_right, u32 volume_left, u32 note) {
    s32 flags;
    voice[14] = 0;
    flags = SoundNoteInit(voice, sample_id, volume, note);
    voice[16] = volume_right;
    voice[17] = volume_left;
    voice[14] = flags;
}

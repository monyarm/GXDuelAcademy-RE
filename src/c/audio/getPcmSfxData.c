// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"
#include "structs/SfxSlot.h"

extern const u8 sound_channel_map[SFX_SLOT_COUNT];

/* where the sound effect is in its sample's data; NULL while it does not play */
const s8 *GetPcmSfxData(s32 sound) {
    s32 i = SFX_SLOT_COUNT - 1;
    struct SfxSlot *slot = &SfxSlots[i];

    do {
        if (slot->flags & SFX_PLAYING && slot->sound == sound) {
            struct MixerVoice *voice = &MixerVoices[sound_channel_map[i]];
            if (voice->flags & MIXER_VOICE_PLAYING) return voice->data;
            break;
        }
        slot--;
    } while (--i >= PCM_SFX_SLOT);
    return NULL;
}

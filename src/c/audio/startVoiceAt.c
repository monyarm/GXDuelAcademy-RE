#include "global.h"
#include "structs/Mixer.h"

s32 SetVoiceSample(struct MixerVoice *voice, u32 sample_id, u32 volume, u32 note);

void StartVoiceAt(struct MixerVoice *voice, u32 sample_id, u32 volume, u32 volume_right, u32 volume_left,
                  u32 note) {
    s32 flags;

    voice->flags = 0;
    flags = SetVoiceSample(voice, sample_id, volume, note);
    voice->volume_right = volume_right;
    voice->volume_left = volume_left;
    voice->flags = flags;
}

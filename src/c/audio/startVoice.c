#include "global.h"
#include "structs/Mixer.h"

s32 SetVoiceSample(struct MixerVoice *voice, u32 sample_id, u32 volume, u32 note);

/* the same in the middle and at full volume; nothing calls it */
void StartVoice(struct MixerVoice *voice, u32 sample_id, u32 volume, u32 note) {
    voice->flags = 0;
    voice->flags = SetVoiceSample(voice, sample_id, volume, note);
}

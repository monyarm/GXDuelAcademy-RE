// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"
#include "game/sample.h"
#include "structs/Mixer.h"

/* gives the voice its sample; returns the flags that start it */
s32 SetVoiceSample(struct MixerVoice *voice, s32 sample_id, s32 volume, s32 note) {
    u32 number = SAMPLE_NUMBER(sample_id);
    const struct Sample *const *samples;
    const struct Sample *sample;
    s32 length;
    s32 value; /* the step, then the flags */

    if (!(sample_id & (SAMPLE_DIRECT | SAMPLE_EXTRA))) samples = sound_archive_ptr_table;
    else if (!(sample_id & SAMPLE_EXTRA)) samples = sound_direct_table;
    else samples = SoundDriver.extra_samples;
    sample = samples[number];
    voice->packed_repeat = 0;
    voice->volume = volume;
    voice->volume_left = 63;
    voice->volume_right = 63;
    voice->sample = sample_id & ~0x1000;
    value = ScaleToMixerRate(sample->rate) * *(sound_pcm_pitch + note) >> 12;
    VOICE_STEP_AND_PHASE(voice) = value;
    length = sample->length;
    voice->start = sample->data;
    value = MIXER_VOICE_PLAYING;
    if (length < 0) {
        length = PACKED_SAMPLE_LENGTH(length);
        value = MIXER_VOICE_PLAYING | MIXER_VOICE_PACKED;
        voice->start = sample->data + PACKED_SAMPLE_DELTAS;
    }
    voice->data = voice->start;
    voice->left = length;
    if (sample_id & SAMPLE_REVERSE) {
        voice->data = voice->start + (sample->length - 1);
        value |= MIXER_VOICE_REVERSE;
    } else if (sample->loop >= 0) value |= MIXER_VOICE_LOOP;
    return value;
}

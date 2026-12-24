// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"

s32 CountPlayingVoices(void) {
    struct MixerVoice *voice = MixerVoices;
    s32 count = 0;
    s32 i;

    for (i = 0; i < MIXER_VOICE_COUNT; voice++, i++)
        if (voice->flags & MIXER_VOICE_PLAYING) count++;
    return count;
}

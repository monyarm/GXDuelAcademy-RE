// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"

#define MIXER_CODE_SIZE 0x480

void InitMixer(void) {
    struct MixerVoice *voice = MixerVoices;
    u32 i = MIXER_VOICE_COUNT;
    u8 *samples = MixerOutput.samples[0];
    const void *code = MixSound;
    u8 *dst = MixerCode;
    u8 *sample;

    do {
        voice->flags = 0;
        voice->sample = 0;
        voice++;
    } while (--i != 0);
    sample = samples;
    do {
        *sample++ = 0;
        i++;
    } while (i < sizeof(MixerOutput.samples));
    {
        vu32 *dma = &REG_DMA3SAD;

        dma[0] = (u32)code;
        dma[1] = (u32)dst;
        dma[2] = DMACNT_ENABLE | DMACNT_32 | MIXER_CODE_SIZE / 4;
        dma[2];
        while (dma[2] & DMACNT_ENABLE);
    }
}

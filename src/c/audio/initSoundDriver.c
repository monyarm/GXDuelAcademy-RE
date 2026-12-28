// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"

void StartSoundOutput(void);

void InitSoundDriver(u8 **code) {
    struct EchoUnit *unit;
    s32 i;

    REG_SOUNDBIAS = (REG_SOUNDBIAS & 0x3FFF) | 0x4000;
    REG_SOUNDCNT_X = 0;
    STOP_FIFO_DMA(1, MixerOutput.samples[0]);
    STOP_FIFO_DMA(2, MixerOutput.samples[1]);
    *(vu32 *)&REG_DMA1CNT_L = 0;
    if (code != NULL) *code = MixerCode;
    SoundDriver.mixer_rate = 0;
    EchoVoices = 0;
    for (unit = EchoUnits, i = 0; i < 3; unit++, i++) {
        unit->buffer = NULL;
        unit->delay = 0;
        unit->position = 0;
        unit->next_volume = 0;
        unit->volume = 0;
        unit->voices.all = 0;
        unit->active_voices = 0;
        unit->next_delay = 127;
        unit->base_delay = 127;
    }
    StartSoundOutput();
}

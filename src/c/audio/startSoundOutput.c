// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"

void ResetSoundDriver(void);
void SetStereo(s32 on);

void StartSoundOutput(void) {
    s32 i;

    REG_IE &= ~(IE_DMA1 | IE_TIMER0) & 0xFFFF;
    STOP_FIFO_DMA(1, MixerOutput.samples[0]);
    STOP_FIFO_DMA(2, MixerOutput.samples[1]);
    *(vu32 *)&REG_DMA1CNT_L = 0;
    REG_SOUNDCNT_X = SOUNDCNT_X_ENABLE;
    REG_SOUNDCNT_L = 0;
    REG_SOUNDCNT_H = 0x8800;
    REG_SOUND1CNT_L = 0;
    REG_SOUND1CNT_H = 0;
    REG_SOUND1CNT_X = 0x8000;
    REG_SOUND2CNT_L = 0;
    REG_SOUND2CNT_H = 0x8000;
    REG_SOUND3CNT_L = 0;
    REG_SOUND3CNT_H = 0;
    REG_SOUND3CNT_X = 0;
    REG_SOUND4CNT_L = 0;
    REG_SOUND4CNT_H = 0;
    ResetSoundDriver();
    for (i = 8; i != 0; i--) {
        *(vu32 *)&REG_FIFO_A = 0;
        *(vu32 *)&REG_FIFO_B = 0;
    }
    DmaSet(1, MixerOutput.samples[0], &REG_FIFO_A,
           DMACNT_ENABLE | DMACNT_IRQ | DMACNT_AT_SPECIAL | DMACNT_32 | DMACNT_REPEAT | 4);
    DmaSet(2, MixerOutput.samples[1], &REG_FIFO_B,
           DMACNT_ENABLE | DMACNT_AT_SPECIAL | DMACNT_32 | DMACNT_REPEAT | 4);
    REG_IE |= IE_DMA1;
    SetMixerRate(SoundDriver.mixer_rate);
    REG_SOUNDCNT_L = 0xBB77;
    REG_SOUNDCNT_H = 0xA90E;
    SetStereo(1);
}

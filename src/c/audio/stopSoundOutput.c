// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"

void ResetSoundDriver(void);

void StopSoundOutput(void) {
    ResetSoundDriver();
    STOP_FIFO_DMA(1, MixerOutput.samples[0]);
    STOP_FIFO_DMA(2, MixerOutput.samples[1]);
    *(vu32 *)&REG_DMA1CNT_L = 0;
    *(vu32 *)&REG_TM0CNT_L = 0;
    REG_IE &= ~(IE_DMA1 | IE_TIMER0) & 0xFFFF;
    REG_SOUNDCNT_H = 0x8800;
    REG_SOUNDCNT_L = 0;
    REG_SOUNDCNT_X = 0;
    SetEchoVolume(0, 0, 0);
    SetEchoVolume(1, 0, 0);
}

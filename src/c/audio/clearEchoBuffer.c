// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"

void ClearEchoBuffer(s32 index) {
    s8 *buffer = EchoUnits[index].buffer;
    s32 i;

    if (buffer == NULL) return;
    for (i = 0; i < 8; i++) {
        vu32 *dma = &REG_DMA3SAD;
        vu32 zero;

        zero = 0;
        dma[0] = (u32)&zero;
        dma[1] = (u32)buffer;
        dma[2] = DMACNT_ENABLE | DMACNT_SRC_FIXED | DMACNT_16 | ECHO_BUFFER_SIZE / 8 / 2;
        dma[2];
        while (dma[2] & DMACNT_ENABLE);
        buffer += ECHO_BUFFER_SIZE / 8;
    }
}

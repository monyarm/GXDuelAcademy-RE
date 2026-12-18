#include "global.h"

#define DMA_ON 0x80000000   /* DMA3 control word: enable bit */

/* Copies `size` bytes from `src` to `dst` by DMA3 in halfwords, 0x100 bytes per
   transfer, waiting for each transfer to finish. */
void F_080E1D84(u8 *dst, u8 *src, s32 size)
{
    for (; size > 0xFF; size -= 0x100, dst += 0x100, src += 0x100) {
        vu32 *dma = &REG_DMA3SAD;
        dma[0] = (u32)src;
        dma[1] = (u32)dst;
        dma[2] = DMA_ON | 0x80;
        dma[2];
        {
            vu32 *busy = &REG_DMA3SAD;
            while (busy[2] & DMA_ON)
                ;
        }
    }
    if (size > 0) {
        vu32 *dma = &REG_DMA3SAD;
        dma[0] = (u32)src;
        dma[1] = (u32)dst;
        dma[2] = DMA_ON | (size / 2);
        dma[2];
    }
    {
        vu32 *busy = &REG_DMA3SAD;
        while (busy[2] & DMA_ON)
            ;
    }
}

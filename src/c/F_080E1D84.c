#include "global.h"

/* Copies `size` bytes from `src` to `dst` by DMA3 in halfwords, 0x100 bytes per
   transfer, waiting for each transfer to finish. */
void F_080E1D84(u8 *dst, u8 *src, s32 size)
{
    for (; size > 0xFF; size -= 0x100, dst += 0x100, src += 0x100) {
        DmaCopy16(3, src, dst, 0x100);
        DmaWait(3);
    }
    if (size > 0)
        DmaCopy16(3, src, dst, size);
    DmaWait(3);
}

#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

/* copies by the CPU, the BIOS or DMA, whatever SysState.gfx_flags asks for */
void CopyData(void *dst, const void *src, s32 size) {
    if (SysState.gfx_flags & GFX_COPY_BY_CPU) {
        LoadDataInWordChuncks(dst, src, size);
    } else if (SysState.gfx_flags & GFX_COPY_BY_BIOS) {
        CpuSet(src, dst, CPU_SET_COUNT(size / 2));
    } else {
        while (size > 0x3FF) {
            DmaCopy16(3, src, dst, 0x400);
            DmaWait(3);
            size -= 0x400;
            dst += 0x400;
            src += 0x400;
        }
        if (size > 0) DmaCopy16(3, src, dst, size);
        DmaWait(3);
    }
}

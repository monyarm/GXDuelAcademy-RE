#include "global.h"
#include "structs/ScreenWork.h"

void FastClearMemory(void *, s32);

void ClearPuzzleTitle(void) {
    void *dst;

    dst = (void *)&VRAM[0xC00];
    REG_DISPCNT &= (u16)~DISPCNT_BG3;
    FastClearMemory(dst, 0x80);
}

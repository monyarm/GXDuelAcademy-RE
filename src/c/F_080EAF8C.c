#include "global.h"
#include "structs/ScreenWork.h"

void FastClearMemory(void *, s32);

extern u8 ScreenWork_[] asm("ScreenWork");

void F_080EAF8C(void) {
    void *dst;

    dst = (void *)&VRAM[0xC00];
    REG_DISPCNT &= 0xF7FF;
    FastClearMemory(dst, 0x80);
}

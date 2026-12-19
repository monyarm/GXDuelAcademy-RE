#include "global.h"
#include "structs/ScreenWork.h"

void FastClearMemory(void *, s32);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 __bss_end[];
extern u8 F_080EA4D4[];

void F_080EA6E4(u16 arg0);

void F_080EAF8C(void) {
    void *dst;

    dst = (void *)&VRAM[0xC00];
    REG_DISPCNT &= 0xF7FF;
    FastClearMemory(dst, 0x80);
}

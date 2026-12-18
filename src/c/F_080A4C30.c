#include "global.h"

extern u32 ui_system_debug_font_pal;

void F_080A4C30(void) {
    *(volatile u16 *)67108872 = 3586;
    *(volatile u16 *)67108874 = 7689;
    *(volatile u16 *)67108876 = 3972;
    *(volatile u16 *)67108878 = 7951;
    CallsFastClearMemory(192 << 19, 192 << 9);
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 480, &ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks(160 << 19, &ui_system_debug_font_pal, 32);
}

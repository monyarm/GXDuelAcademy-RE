#include "global.h"

extern u32 ui_system_debug_font_pal;

void InitExamDisplay(void) {
    REG_BG0CNT = 3586;
    REG_BG1CNT = 7689;
    REG_BG2CNT = 3972;
    REG_BG3CNT = 7951;
    CallsFastClearMemory((u32)&VRAM, sizeof(VRAM));
    LoadDataInWordChuncks((u32)&OBJ_PLTT + 480, &ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks((u32)&PLTT, &ui_system_debug_font_pal, 32);
}

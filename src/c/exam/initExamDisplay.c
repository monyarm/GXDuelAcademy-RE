#include "global.h"

extern const u16 ui_system_debug_font_pal[];
void CallsFastClearMemory(void *dst, u32 size);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

void InitExamDisplay(void) {
    REG_BG0CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(14);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(30);
    REG_BG2CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_8BPP | BGCNT_SCREENBASE(15);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(31);
    CallsFastClearMemory((void *)&VRAM, sizeof(VRAM));
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x1E0, ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks((void *)&PLTT, ui_system_debug_font_pal, 32);
}

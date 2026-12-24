#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void CallsFastClearMemory(void *dst, u32 size);

void FreeExamChoiceTexts(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;
    void *map = (u8 *)&VRAM + 0x7800;

    REG_DISPCNT &= ~DISPCNT_BG2;
    CallsFastClearMemory(map, 0x800);
    for (i = 0; i < 2; i++) FreeSprite(screen->arrows[i]);
}

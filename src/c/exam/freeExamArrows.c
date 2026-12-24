#include "global.h"
#include "structs/SysState.h"

void FreeExamArrows(void) {
    u32 i;
    s32 *p;
    u8 *base = (u8 *)SysState.exam_screen;
    for (i = 0, p = (s32 *)(base + 0x4D4); i <= 3; i++) FreeSprite(*p++);
}

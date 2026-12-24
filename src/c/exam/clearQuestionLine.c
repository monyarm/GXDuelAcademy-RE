#include "global.h"

void ClearQuestionLine(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0x71C0);
    u32 i;

    for (i = 0; i < 64; i++) *map++ = 0;
}

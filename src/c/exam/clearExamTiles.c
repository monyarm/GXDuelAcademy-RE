#include "global.h"

void InitExamMaps(void);

/* the first tile of both blocks stays empty */
void ClearExamTiles(void) {
    u16 *tiles = (u16 *)&VRAM;
    u32 i;

    for (i = 0; i < 16; i++) *tiles++ = 0;
    tiles = (u16 *)((u8 *)&VRAM + 0x4000);
    for (i = 0; i < 32; i++) *tiles++ = 0;
    InitExamMaps();
}

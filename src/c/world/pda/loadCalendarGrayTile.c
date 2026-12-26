#include "global.h"
#include "structs/ScreenWork.h"

void LoadCalendarGrayTile(void) {
    s32 i;
    vu16 *tile;

    *(vu16 *)&PLTT[0xC] = 0x294A;
    tile = (vu16 *)&VRAM[0x8040];
    for (i = 0; i < 16; i++) *tile++ = 0x6666;
}

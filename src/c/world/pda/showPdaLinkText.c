#include "global.h"

s32 ShowPdaLinkText(void) {
    FastClearMemory(BG_TILE_ADDRESS(0, 128), 0x400);
    DrawPdaLinkText();
    return 1;
}

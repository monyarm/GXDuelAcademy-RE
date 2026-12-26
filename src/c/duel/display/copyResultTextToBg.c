#include "global.h"

s32 CopyTextToBg(s32, s32); /* extern */

void CopyResultTextToBg(void) {
    CopyTextToBg((u32)BG_TILE_ADDRESS(1, 136), 0);
}

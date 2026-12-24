#include "global.h"

s32 CopyTextToBg(s32, s32); /* extern */

void CopyResultTextToBg(void) {
    CopyTextToBg((u32)&VRAM[0x5100], 0);
}

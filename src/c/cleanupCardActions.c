#include "global.h"

extern u32 UnkRam_020214E0;

void CleanupCardActions(void) {
    u8 *p0;
    p0 = (u8 *)&UnkRam_020214E0;
    if (p0[3428] != 0) ProcessCardActions();
    p0[3428] = 0;
    FastClearMemory((u32)&UnkRam_020214E0 + 2404, 128 << 1);
    return;
}

#include "global.h"

extern u32 UnkRam_0201A550;

s32 F_080734F8(void) {
    FastClearMemory(&UnkRam_0201A550, 22448);
    F_080220D4(32791);
    return 1;
}

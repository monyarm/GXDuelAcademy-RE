#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_08091D28(void) {
    s32 v0;
    if ((64 & BaseMemoryAddr) == 0) {
        v0 = (u16)F_08009EA0();
    } else {
        v0 = 1;
    }
    return v0;
}

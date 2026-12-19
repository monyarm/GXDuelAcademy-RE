#include "global.h"

extern u8 SaveData;

s32 F_08091D28(void) {
    s32 v0;
    if (BIT(SaveData, 6) == 0) {
        v0 = (u16)F_08009EA0();
    } else {
        v0 = 1;
    }
    return v0;
}

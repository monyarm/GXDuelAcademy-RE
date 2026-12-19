#include "global.h"

extern u8 SaveData;

s32 F_080E74E8(void) {
    s32 v0;
    if (F_080E25BC(((u32)(SaveData << 27) >> 30) + 1) == 0) {
        v0 = 0;
    } else {
        *(u16 *)(128 << 19) = 0;
        v0 = 1;
    }
    return v0;
}

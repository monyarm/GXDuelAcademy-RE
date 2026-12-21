#include "global.h"

extern u8 SaveData__u8[] asm("SaveData");

s32 GetTimedDuelClearCount(void) {
    s32 v1;
    u32 v2;
    v1 = 0;
    v2 = 1;
    do {
        if (SaveData__u8[0x5B20 + (v2 << 2)] << 30 < 0) v1 = v1 + 1;
        v2 = v2 + 1;
    } while (v2 <= 200);
    return v1;
}

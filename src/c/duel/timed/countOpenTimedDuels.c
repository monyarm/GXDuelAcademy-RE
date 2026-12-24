#include "global.h"

extern u32 SaveData;

extern u8 SaveData__u8[] asm("SaveData");
s32 CountOpenTimedDuels(void) {
    s32 v1;
    u32 v2;
    v1 = 0;
    v2 = 0;
    do {
        if (SaveData__u8[24132 + (v2 << 2)] << 31 != 0) v1 = v1 + 1;
        v2 = v2 + 1;
    } while (v2 <= 99);
    return v1;
}

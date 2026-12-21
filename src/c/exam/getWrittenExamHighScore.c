#include "global.h"

extern u8 SaveData__u8[] asm("SaveData");

s32 GetWrittenExamHighScore(void) {
    s32 v1;
    u32 v2;
    v1 = 0;
    v2 = 0;
    do {
        if (SaveData__u8[0x5E44 + (v2 << 2)] << 30 < 0) v1 = v1 + 1;
        v2 = v2 + 1;
    } while (v2 <= 99);
    return v1;
}

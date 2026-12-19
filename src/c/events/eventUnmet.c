#include "global.h"

void UpdateHeadChecksum(void);

extern u8 SaveData[];

typedef struct
{
    u8 f0:1;
    u8 f1:1;
    u8 f2:1;
    u8 f3:1;
    u8 f4:1;
    u8 f5:1;
    u8 f6:1;
    u8 f7:1;
} BitsT;

s32 EventUnmet(u16 *p) {
    u8 *b = SaveData;
    ((BitsT *)(b + p[0] * 12 + 0x4CEC))->f0 = 0;
    ((BitsT *)(b + p[0] * 12 + 0x4CEC))->f2 = 0;
    UpdateHeadChecksum();
    return 1;
}

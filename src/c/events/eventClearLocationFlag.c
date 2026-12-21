#include "global.h"

void UpdateHeadChecksum(void);
extern u8 SaveData[];

s32 EventClearLocationFlag(u16 *p) {
    u8 *b = SaveData;
    u32 mask = 1;
    b[p[0] * 4 + 0x4E9C] &= ~mask;
    UpdateHeadChecksum();
    return 1;
}

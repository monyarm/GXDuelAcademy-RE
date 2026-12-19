#include "global.h"

void UpdateHeadChecksum(void);

extern u8 SaveData[];

s32 EventMet(u16 *p) {
    u8 *b = SaveData;
    b[p[0] * 12 + 0x4CEC] |= 1;
    b[p[0] * 12 + 0x4CEC] |= 4;
    UpdateHeadChecksum();
    return 1;
}

s32 EventUnmet(u16 *p);

s32 F_0809DDC0(u16 *p);

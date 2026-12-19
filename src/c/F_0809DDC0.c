#include "global.h"

void F_080E6EF8(void);

extern u8 SaveData[];

s32 EventMet(u16 *p);

s32 EventUnmet(u16 *p);

s32 F_0809DDC0(u16 *p) {
    u8 *b = SaveData;
    b[p[0] * 4 + 0x4E9C] |= 1;
    F_080E6EF8();
    return 1;
}

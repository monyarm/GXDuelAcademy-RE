#include "global.h"

extern u8 BaseMemoryAddr[];

s32 F_080CB314(void);

s32 F_080CB3EC(void);

s32 F_080CB430(void)
{
    s32 r = 0;
    u8 *b = BaseMemoryAddr;
    u8 v = b[0x4CE8];
    u32 hi = (u32)(v << 26) >> 28;

    if ((b[0x4D40] & 4) == 0)
        r = 0x1;
    if (r == 0) {
        r = 0x82;
        if (hi > 2) {
            r = 0x8E;
            if (hi <= 0xA)
                r = 0x88;
        }
    }
    return r;
}

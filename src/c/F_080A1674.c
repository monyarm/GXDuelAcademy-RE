#include "global.h"

typedef struct
{
    u8 pad[0x26];
    u16 f26;
} UnkRam03002EC0T;

extern UnkRam03002EC0T UnkRam_03002EC0;

void F_080A1674(void) {
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F1F;
    REG_WIN0H = 0xF0;
    REG_WIN0V = 0x88A0;
    REG_DISPCNT |= 0x2000;
    REG_BLDCNT = 0x3FD8;
    REG_BLDY = 8;
    UnkRam_03002EC0.f26 = 0x14;
}

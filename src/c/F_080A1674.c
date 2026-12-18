#include "global.h"

s32 DialogUpdateAndCheckBusy(void);

typedef struct {
    u8 pad[0x26];
    u16 f26;
} UnkRam03002EC0T;

extern UnkRam03002EC0T UnkRam_03002EC0;

typedef struct {
    u8 pad[0x1A4];
    union {
        u8 raw;
        struct {
            u8 b0 : 1;
            u8 b1 : 1;
            u8 b2 : 1;
            u8 b3 : 1;
            u8 b4 : 1;
            u8 b5 : 1;
            u8 b6 : 1;
            u8 b7 : 1;
        } bits;
    } f;
} UnkRam030030D0T;

extern UnkRam030030D0T UnkRam_030030D0P;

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

void F_080A17E4(void);

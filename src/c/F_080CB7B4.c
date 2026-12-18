#include "global.h"

#include "global.h"

typedef struct {
    u8 pad0[0x4CE8];
    u8 b0 : 2;
    u8 x : 4;
    u8 b1 : 2;
    u8 pad1[0x4DB8 - 0x4CE9];
    u8 flag1;
    u8 pad2[0x4DC4 - 0x4DB9];
    u8 flag2;
} BaseMemoryT;

extern BaseMemoryT BaseMemoryAddr;

s32 F_080CB470(void);

s32 F_080CB76C(void);

s32 F_080CB7B4(void) {
    s32 r = 0;
    if ((BaseMemoryAddr.flag2 & 4) == 0) r = 0x13D;
    if (r != 0) return r;
    if (BaseMemoryAddr.x <= 2) r = 0x1A4;
    else if (BaseMemoryAddr.x <= 0xA) r = 0x104;
    return r;
}

s32 F_080CB800(void);

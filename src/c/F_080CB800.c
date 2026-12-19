#include "global.h"

typedef struct
{
    u8 pad0[0x4CE8];
    u8 b0:2;
    u8 x:4;
    u8 b1:2;
    u8 pad1[0x4DB8 - 0x4CE9];
    u8 flag1;
    u8 pad2[0x4DC4 - 0x4DB9];
    u8 flag2;
} BaseMemoryT;

extern BaseMemoryT BaseMemoryAddr;

s32 F_080CB800(void) {
    u8 new_var;
    s32 r;
    if (BaseMemoryAddr.x <= 2) {
        r = 0x109;
        return r;
    }
    new_var = BaseMemoryAddr.x;
    r = 0x113;
    if (new_var <= 0xA) {
        r -= 5;
    }
    return r;
}

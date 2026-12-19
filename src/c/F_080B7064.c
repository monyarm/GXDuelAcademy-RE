#include "global.h"

struct R
{
    u32 unk_0;
    u16 unk_4;
    u8 unk_6[6];
};
extern struct R BaseMemoryAddr[];

s32 F_080B7064(u16 a0) {
    if ((u8)(BaseMemoryAddr[a0 - 1].unk_4 >> 3) != 0) return 0;
    else return 1;
}

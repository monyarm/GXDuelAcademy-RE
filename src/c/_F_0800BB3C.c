#include "global.h"
#include "structs/DuelState.h"

struct O
{
    u32 f4:4;
    u32 pad28:28;
    u8 mid[24];
    u32 low16:16;
    u32 pad1:1;
    u32 g4:4;
    u32 f8:8;
    u32 top3:3;
};

void F_0800BB3C(u8 a0) {
    struct O *p = (struct O *)&DuelState;

    p->f8 = a0;
    p->g4 = 0;
    p->f4 = 1;
}

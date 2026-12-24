#include "global.h"
#include "structs/MonsterRecord.h"

s32 F_0806CA2C(u32, u32, u32, u32);

struct Overlay
{
    u8 pad[0x5E];
    u8 field;
};

void SummonToken(u32 a0, u32 a1, u32 a2) {
    if ((u16)F_0806CA2C(a0, a1, a2, 1) != 0) {
        struct Overlay *p = (struct Overlay *)&MonsterRecord;
        u32 mask = 0x3C;
        p->field = (p->field & ~mask) | 0x20;
    }
}

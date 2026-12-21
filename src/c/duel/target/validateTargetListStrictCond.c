#include "global.h"

/* same code as ValidateTargetListStrict */
extern u8 LifePoints[];

struct E
{
    u8 f:4;
    u8 b:4;
};

s32 ValidateTargetList(s32, s32, s32, s32, s32);
void F_08051650(u8 *p, u8 v);

u16 ValidateTargetListStrictCond(u8 a, s32 b, s32 c) {
    return ValidateTargetList(0, a, b, c, 1);
}

void F_08051650(u8 *p, u8 v);

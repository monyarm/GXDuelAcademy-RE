#include "global.h"

/* identical to ValidateTargetListStrict (matched), with its names changed by decompdecomp */
extern u8 LifePoints[];

struct E
{
    u8 f:4;
    u8 b:4;
};

s32 ValidateTargetList(s32, s32, s32, s32, s32);
s32 PlaySfx(s32);
s32 DrawDialogueNumber(s32, u16, s32);
void F_08051650(u8 *p, u8 v);

u16 ValidateTargetListStrictCond(u8 a, s32 b, s32 c) {
    return ValidateTargetList(0, a, b, c, 1);
}

s32 FindUpkeepCost(u32 arg0);

void F_08051650(u8 *p, u8 v);

s32 F_08051680(u8 *p, u16 v);

void F_080516C8(u8 *p, s32 v);

#include "global.h"

s32 ValidateTargetList(s32, s32, s32, s32, s32);
void AddEffectTarget(u8 *p, u8 v);

u16 ValidateTargetListStrict(u8 a, s32 b, s32 c) {
    return ValidateTargetList(0, a, b, c, 1);
}

void AddEffectTarget(u8 *p, u8 v);

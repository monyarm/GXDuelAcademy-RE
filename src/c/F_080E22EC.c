#include "global.h"

s32 __divsi3(s32 a0, s32 a1);

s32 F_080E22EC(s32 a0)
{
    a0 = a0 * 5 + 5;
    return __divsi3(a0, 10);
}

s32 F_080E2304(s32 a0);

#include "global.h"

s32 F_080F240C(s32 a0, s32 a1);

s32 F_080E22EC(s32 a0);

s32 F_080E2304(s32 a0)
{
    a0 = a0 * 5 + 4;
    return F_080F240C(a0, 10);
}

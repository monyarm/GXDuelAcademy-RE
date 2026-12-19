#include "global.h"

struct Struct0
{
    u8 field_0;
    u8 _pad0[1];
    u8 field_2;
    u16 field_4;
};
s32 EffectGainLpOnBattleDamage(struct Struct0 *a0) {
    if ((8 & a0->field_2) == 0) F_0801AD6C((u32)(a0->field_0 << 31) >> 31, a0->field_4);
    return 0;
}

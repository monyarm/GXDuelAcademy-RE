#include "global.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
    u8 _pad0[4];
    u8 field_8;
    u8 field_9;
};
s32 EffectBESCrystalCore(struct Struct0 *a0) {
    if ((15 & a0->field_8) == 1) {
        if (CallCanTarget(a0, a0->field_9) != 0) {
            F_0801A36C((u32)(a0->field_0.byte << 31) >> 31, a0->field_9, 0, 0);
            F_08018850((u32)(a0->field_0.half << 23) >> 24);
        }
    }
    return 0;
}

#include "global.h"

struct Struct0
{
    u8 field_0;
    u8 _pad0[1];
    u8 field_2;
    u8 _pad1[3];
    u16 field_6;
};
s32 EffectMechaDogMarron(struct Struct0 *a0) {
    if ((8 & a0->field_2) == 0) {
        InflictDamage(1 - ((u32)(a0->field_0 << 31) >> 31), 250 << 2);
        if (a0->field_6 != 255) InflictDamage((u32)(a0->field_0 << 31) >> 31, 250 << 2);
    }
    return 0;
}

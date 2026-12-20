#include "global.h"

// name: low confidence, shared by Emes the Infinity; Satellite Cannon

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 EffectGainAtk(struct Struct0 *a0) {
    s32 v0;
    s32 v2;
    v0 = 1;
    if ((v0 & a0->field_0.byte) != 0) {
        v2 = 32832;
    } else {
        v2 = 64;
    }
    QueueActionParam(v2, (u32)(a0->field_0.half << 23) >> 24);
    if ((v0 & (u8)a0->field_0.half) != 0) {
        v2 = 32769;
    } else {
        v2 = 1;
    }
    QueueActionParam(v2, (u32)(a0->field_0.half << 23) >> 24);
    return 0;
}

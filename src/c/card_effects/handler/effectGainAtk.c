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
    s32 action;
    v0 = 1;
    if ((v0 & a0->field_0.byte) != 0) {
        action = 32832;
    } else {
        action = 64;
    }
    QueueActionParam(action, (u32)(a0->field_0.half << 23) >> 24);
    if ((v0 & (u8)a0->field_0.half) != 0) {
        action = 32769;
    } else {
        action = 1;
    }
    QueueActionParam(action, (u32)(a0->field_0.half << 23) >> 24);
    return 0;
}

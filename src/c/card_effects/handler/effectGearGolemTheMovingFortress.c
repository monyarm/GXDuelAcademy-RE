#include "global.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 EffectGearGolemTheMovingFortress(struct Struct0 *a0) {
    s32 v0;
    if ((1 & a0->field_0.byte) != 0) {
        v0 = 32827;
    } else {
        v0 = 59;
    }
    DrawDialogueNumber(v0, (u32)(a0->field_0.half << 23) >> 24, 14);
    return 0;
}

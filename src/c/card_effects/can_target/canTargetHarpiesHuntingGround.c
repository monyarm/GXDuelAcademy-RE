#include "global.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte[2];
    } field_0;
};
s32 CanTargetHarpiesHuntingGround(struct Struct0 *a0, u16 a1) {
    if ((30 & a0->field_0.byte[1]) == 12 && a1 != (u32)(a0->field_0.half << 23) >> 24) {
        return (u16)CanTargetSpellTrap(a0, a1);
    } else {
        return 1;
    }
}

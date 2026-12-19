#include "global.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 ConditionRitual(struct Struct0 *a0, u32 a1) {
    u8 sp0[16];
    if (ConditionCanActivate(a0, a1) == 0) {
        return 0;
    } else {
        if (F_0802D130() == 0) {
            return 0;
        } else {
            if ((s32)F_0805A5EC((u32)(a0->field_0.byte << 31) >> 31, (u32)(a0->field_0.half << 23) >> 24,
                                sp0) > 0) {
                return 1;
            } else {
                return 0;
            }
        }
    }
}

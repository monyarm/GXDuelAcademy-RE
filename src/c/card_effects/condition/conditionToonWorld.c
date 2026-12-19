#include "global.h"

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 ConditionToonWorld(struct Struct0 *a0) {
    return (u16)F_08030280((u32)(a0->field_0.byte << 31) >> 31, (u32)(a0->field_0.half << 23) >> 24,
                           250 << 2);
}

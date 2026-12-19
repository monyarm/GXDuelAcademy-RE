#include "global.h"

// name: low confidence, shared by Amazon Archer; Hysteric Fairy

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 ConditionTwoTributes(struct Struct0 *a0) {
    if ((s32)F_08010FA4((u32)(a0->field_0.byte << 31) >> 31, 255, 3, (u32)(a0->field_0.half << 23) >> 24) >
        1) {
        return 1;
    } else {
        return 0;
    }
}

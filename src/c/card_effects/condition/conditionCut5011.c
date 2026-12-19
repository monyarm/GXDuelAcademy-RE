#include "global.h"

// used only by cut card 5011 (Seal of the Ancients); names from the Konami card id (YGOPRODeck)

struct Struct0
{
    union
    {
        u16 half;
        u8 byte;
    } field_0;
};
s32 ConditionCut5011(struct Struct0 *a0) {
    s32 v0;
    s32 v1;
    if (F_08030280((u32)(a0->field_0.byte << 31) >> 31, (u32)(a0->field_0.half << 23) >> 24, 250 << 2) == 0) {
        return 0;
    } else {
        v1 = 0;
        v0 = 1;
        do {
            if (F_0800E874(v0 - ((u32)((u8)a0->field_0.half << 31) >> 31), v1) != 0) {
                if (F_0800E888(v0 - ((u32)((u8)a0->field_0.half << 31) >> 31), v1) == 0) return 1;
            }
            v1 = v1 + 1;
        } while (v1 <= 10);
        return 0;
    }
}

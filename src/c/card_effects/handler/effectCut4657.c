#include "global.h"

// used only by cut card 4657 (Kunai with Chain); names from the Konami card id (YGOPRODeck)

struct Struct0
{
    s32 field_0;
    union
    {
        u16 half;
        u8 byte;
    } field_4;
};
s32 EffectCut4657(struct Struct0 *a0) {
    s16 v0;
    s16 v1;
    if ((a0->field_0 & 252 << 11) == 128 << 10) {
        v0 = a0->field_4.byte;
        v1 = (u32)a0->field_4.half >> 8;
        if (F_0800E874(v0, v1) != 0) {
            if (F_0800E8D0(v0, v1) == 0 && (u32)((u8)a0->field_0 << 31) >> 31 != v0)
                ChangeBattlePosition(v0, v1, 0, 0);
        }
    }
    return 0;
}

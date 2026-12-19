#include "global.h"

struct Struct0
{
    u16 field_0;
    u8 field_2;
    u8 _pad0[5];
    u8 field_8;
    u8 field_9;
};
s32 EffectReturnToHand(struct Struct0 *a0) {
    if ((8 & a0->field_2) == 0 && (15 & a0->field_8) == 1) {
        if (CallCanTarget(a0, a0->field_9) != 0) {
            CleanupCardActions();
            SendCardToGraveyard(a0->field_9, 4, (u32)(a0->field_0 << 23) >> 24);
            ProcessCardActions();
        }
    }
    return 0;
}

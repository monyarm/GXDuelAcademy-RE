#include "global.h"
#include "structs/AiSpecialCard.h"

struct Struct0
{
    union
    {
        s32 word;
        u8 byte[3];
    } field_0;
};
s32 EffectStealthBird(struct Struct0 *a0, u32 a1) {
    s32 v0;
    if ((8 & a0->field_0.byte[2]) != 0) {
        return 0;
    } else {
        if ((a0->field_0.word & 252 << 11) == 224 << 8) {
            v0 = EffectBurn(a0, a1);
        } else {
            v0 = EffectTurnFaceDown(a0, a1);
        }
        return (u16)v0;
    }
}

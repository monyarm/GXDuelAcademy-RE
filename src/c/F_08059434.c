#include "global.h"
#include "structs/EffectContext.h"

struct Elem0
{
    u16 field_0;
    u8 _pad0[2];
};
s32 F_08059434(u16 a0) {
    u8 *p0;
    p0 = (u8 *)&EffectContext;
    if ((1 & p0[1996]) != 0 && p0[1349] > 1 ||
        a0 != 0 && ((struct Elem0 *)&EffectContext)[192].field_0 != 0) {
        return 1;
    } else {
        return 0;
    }
}

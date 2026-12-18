#include "global.h"
#include "structs/EffectContext.h"


s32 F_08059B64(u16 a0) {
    s32 *p0;
    p0 = (s32 *)&EffectContext;
    if ((p0[495] & 255 << 10) != 0) {
        if (F_08058E28(a0, 255 << 10, a0) << 16 == 0) {
            return 1;
        } else {
            p0[495] = p0[495] & 4294706175;
        }
    }
    return 0;
}

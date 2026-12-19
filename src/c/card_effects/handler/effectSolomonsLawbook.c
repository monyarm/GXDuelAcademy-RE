#include "global.h"

s32 EffectSolomonsLawbook(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) != 0) {
            v0 = 32814;
        } else {
            v0 = 46;
        }
        F_08022084(v0, 1);
    }
    return 0;
}

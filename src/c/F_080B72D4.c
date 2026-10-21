#include "global.h"

extern s32 D_097EF8AC[];

s32 F_080B72D4(u32 a0, u32 a1) {
    if (a1 == 0) {
        if (a0 <= 11) {
            if (D_097EF8AC[a0] == 0) {
                return 0;
            } else {
                a1 = D_097EF8AC[a0];
            }
        } else {
            return 0;
        }
    }
    return a1;
}

#include "global.h"

// used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)

s32 EffectCut4991(u8 *a0) {
    s32 v0;
    s32 v1;
    s32 v2;
    if (BIT(a0[2], 3) == 0 && FIELD(a0[8], 0, 4) == 1) {
        v0 = 0;
        do {
            if (v0 != 0) {
                v2 = (u32)(*a0 << 31) >> 31;
            } else {
                v2 = 1 - ((u32)(*a0 << 31) >> 31);
            }
            v1 = 0;
            do {
                if (F_0800E874(v2, v1) != 0) {
                    if (F_0800E888(v2, v1) != 0) F_08015A40(v2, v1);
                }
                v1 = v1 + 1;
            } while (v1 <= 4);
            v0 = v0 + 1;
        } while (v0 <= 1);
    }
    return 0;
}

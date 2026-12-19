#include "global.h"

// used only by cut card 5098 (The Mask of Remnants); names from the Konami card id (YGOPRODeck)

s32 EffectCut5098(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) != 0) {
            v0 = 32804;
        } else {
            v0 = 36;
        }
        F_080220D4(v0);
    }
    return 0;
}

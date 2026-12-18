#include "global.h"

// used only by cut card 4205 (Penguin Knight); names from the Konami card id (YGOPRODeck)

s32 EffectCut4205(u8 *a0) {
    s32 v0;
    if ((1 & *a0) != 0) {
        v0 = 32804;
    } else {
        v0 = 36;
    }
    F_080220D4(v0);
    return 0;
}

#include "global.h"

// used only by cut card 4814 (Mesmeric Control); names from the Konami card id (YGOPRODeck)

s32 EffectCut4814(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32818;
        } else {
            v0 = 50;
        }
        DrawDialogueNumber(v0, 1, 0);
    }
    return 0;
}

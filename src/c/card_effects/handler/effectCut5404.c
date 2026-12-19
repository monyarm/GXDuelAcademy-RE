#include "global.h"

// used only by cut card 5404 (Drop Off); names from the Konami card id (YGOPRODeck)

s32 EffectCut5404(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) == 0) {
            v0 = 32816;
        } else {
            v0 = 48;
        }
        DrawDialogueNumber(v0, 1, 0);
    }
    return 0;
}

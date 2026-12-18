#include "global.h"

// used only by cut card 5535 (Hieroglyph Lithograph); names from the Konami card id (YGOPRODeck)

s32 EffectCut5535(u8 *a0) {
    s32 v0;
    if ((1 & *a0) != 0) {
        v0 = 32822;
    } else {
        v0 = 54;
    }
    DrawDialogueNumber(v0, 5535, 1);
    return 0;
}

#include "global.h"
#include "card_ids.h"

// used only by cut card 5267 (Destruction Punch); names from the Konami card id (YGOPRODeck)

s32 EffectCut5267(u8 *a0) {
    s32 v0;
    if (BIT(a0[2], 3) == 0) {
        if ((1 & *a0) != 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, CARD_ORD_5267, 1);
    }
    return 0;
}

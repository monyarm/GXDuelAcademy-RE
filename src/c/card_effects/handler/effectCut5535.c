#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

// used only by cut card 5535 (Hieroglyph Lithograph); names from the Konami card id (YGOPRODeck)

s32 EffectCut5535(struct CardEffectArgs *args) {
    s32 v0;
    if (args->player != 0) {
        v0 = 32822;
    } else {
        v0 = 54;
    }
    DrawDialogueNumber(v0, CARD_ORD_5535, 1);
    return 0;
}

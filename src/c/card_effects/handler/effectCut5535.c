#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

// used only by cut card 5535 (Hieroglyph Lithograph); names from the Konami card id (YGOPRODeck)

s32 EffectCut5535(struct CardEffectArgs *args) {
    s32 action;
    if (args->player != 0) {
        action = 32822;
    } else {
        action = 54;
    }
    QueueActionParams(action, CARD_ORD_5535, 1);
    return 0;
}

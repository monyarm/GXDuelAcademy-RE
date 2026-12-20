#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

// used only by cut card 5267 (Destruction Punch); names from the Konami card id (YGOPRODeck)

s32 EffectCut5267(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            v0 = 32822;
        } else {
            v0 = 54;
        }
        DrawDialogueNumber(v0, CARD_ORD_5267, 1);
    }
    return 0;
}

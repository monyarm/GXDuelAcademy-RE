#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4814 (Mesmeric Control); names from the Konami card id (YGOPRODeck)

s32 EffectCut4814(struct CardEffectArgs *args) {
    s32 v0;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player == 0) {
            v0 = 32818;
        } else {
            v0 = 50;
        }
        DrawDialogueNumber(v0, 1, 0);
    }
    return 0;
}

#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4814 (Mesmeric Control); names from the Konami card id (YGOPRODeck)

s32 EffectCut4814(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player == 0) {
            action = 32818;
        } else {
            action = 50;
        }
        QueueActionParams(action, 1, 0);
    }
    return 0;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4814 (Mesmeric Control); names from the Konami card id (YGOPRODeck)

s32 EffectCut4814(struct CardEffectArgs *args) {
    s32 action;
    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        if (args->player == 0) {
            action = ACTION_PLAYER_1 | ACTION_UNK_50;
        } else {
            action = ACTION_UNK_50;
        }
        QueueActionParams(action, 1, 0);
    }
    return 0;
}

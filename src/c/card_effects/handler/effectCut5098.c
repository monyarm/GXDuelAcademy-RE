#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5098 (The Mask of Remnants); names from the Konami card id (YGOPRODeck)

s32 EffectCut5098(struct CardEffectArgs *args) {
    s32 action;
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) {
        if (args->player != 0) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return 0;
}

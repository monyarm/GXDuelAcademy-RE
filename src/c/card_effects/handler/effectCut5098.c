#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5098 (The Mask of Remnants); names from the Konami card id (YGOPRODeck)

s32 EffectCut5098(struct CardEffectArgs *args) {
    enum Action action;
    if (!args->negated) {
        if (args->player) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return 0;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4769 (Parasite Paracide); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4769(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_SHUFFLE_DECK;
        } else {
            action = ACTION_SHUFFLE_DECK;
        }
        QueueAction(action);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

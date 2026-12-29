#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 5404 (Drop Off); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut5404(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_SET_DROP_OFF_ACTIVE;
        } else {
            action = ACTION_SET_DROP_OFF_ACTIVE;
        }
        QueueActionParams(action, 1, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

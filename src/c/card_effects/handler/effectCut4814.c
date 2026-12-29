#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4814 (Mesmeric Control); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4814(struct CardEffectArgs *args)
{
    enum Action action;
    if (!args->negated) {
        if (!args->player) {
            action = ACTION_PLAYER_1 | ACTION_FORBID_POSITION_CHANGES;
        } else {
            action = ACTION_FORBID_POSITION_CHANGES;
        }
        QueueActionParams(action, 1, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"
#include "structs/EffectContext.h"

// used only by cut card 5535 (Hieroglyph Lithograph); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut5535(struct CardEffectArgs *args)
{
    enum Action action;
    if (args->player) {
        action = ACTION_PLAYER_1 | ACTION_CARD_EFFECT;
    } else {
        action = ACTION_CARD_EFFECT;
    }
    QueueActionParams(action, CARD_ORD_5535, 1);
    return EFFECT_HANDLER_STEP_DONE;
}

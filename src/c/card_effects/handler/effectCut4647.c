#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4647 (Invader of the Throne); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4647(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    return EFFECT_HANDLER_STEP_DONE;
}

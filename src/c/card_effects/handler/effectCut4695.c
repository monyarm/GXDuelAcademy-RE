#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 4695 (Reverse Trap); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut4695(struct CardEffectArgs *args)
{
    /* both paths return EFFECT_HANDLER_STEP_DONE; the negated test is kept because the original instructions test it */
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    return EFFECT_HANDLER_STEP_DONE;
}

#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 5261 (Collected Power); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut5261(struct CardEffectArgs *args)
{
    /* both paths return EFFECT_HANDLER_STEP_DONE; the negated test is kept because the original instructions test it */
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    return EFFECT_HANDLER_STEP_DONE;
}

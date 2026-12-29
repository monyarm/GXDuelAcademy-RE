#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

// used only by cut card 5153 (Type Zero Magic Crusher); names from the Konami card id (YGOPRODeck)

enum EffectHandlerStep EffectCut5153(struct CardEffectArgs *args)
{
    if (!args->negated) InflictDamage(OPPONENT(args->player), 500);
    return EFFECT_HANDLER_STEP_DONE;
}

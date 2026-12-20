#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5153 (Type Zero Magic Crusher); names from the Konami card id (YGOPRODeck)

s32 EffectCut5153(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args) == 0) InflictDamage(OPPONENT(args->player), 500);
    return 0;
}

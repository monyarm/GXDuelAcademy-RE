#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4647 (Invader of the Throne); names from the Konami card id (YGOPRODeck)

s32 EffectCut4647(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_NEGATED(args)) return 0;
    return 0;
}

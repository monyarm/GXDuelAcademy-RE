#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 4695 (Reverse Trap); names from the Konami card id (YGOPRODeck)

s32 EffectCut4695(struct CardEffectArgs *args) {
    /* both paths return 0; the negated test is kept because the original instructions test it */
    if (CARD_EFFECT_ARGS_NEGATED(args)) return 0;
    return 0;
}

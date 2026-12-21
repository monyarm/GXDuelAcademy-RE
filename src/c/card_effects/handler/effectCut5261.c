#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 5261 (Collected Power); names from the Konami card id (YGOPRODeck)

s32 EffectCut5261(struct CardEffectArgs *args) {
    /* both paths return 0; the negated test is kept because the original instructions test it */
    if (CARD_EFFECT_ARGS_NEGATED(args)) return 0;
    return 0;
}

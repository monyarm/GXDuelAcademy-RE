#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 6102 (Dark Mimic LV3); names from the Konami card id (YGOPRODeck)

s32 EffectCut6102(struct CardEffectArgs *args) {
    s32 v0;
    v0 = 1;
    if (TestCardFlagAt(args->location, 14) << 16 != 0) v0 = 2;
    F_0801B28C(args->player, v0);
    return 0;
}

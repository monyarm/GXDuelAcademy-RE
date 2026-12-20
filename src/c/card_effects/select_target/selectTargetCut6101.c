#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 6101 (Dark Mimic LV1); names from the Konami card id (YGOPRODeck)

s32 SelectTargetCut6101(struct CardEffectArgs *args, u32 target) {
    s32 v0;
    if (!CARD_EFFECT_ARGS_IS(args, 3, 2)) {
        v0 = 1;
    } else {
        v0 = (u16)SelectTargetGraveyardCard(args, target, args, target);
    }
    return v0;
}

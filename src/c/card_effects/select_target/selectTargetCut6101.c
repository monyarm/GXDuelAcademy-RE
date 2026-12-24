#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 6101 (Dark Mimic LV1); names from the Konami card id (YGOPRODeck)

s32 SelectTargetCut6101(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (!(args->origin == ORIGIN_MONSTER && args->event == STANDBY_PHASE)) {
        result = 1;
    } else {
        result = (u16)SelectTargetGraveyardCard(args, target, args, target);
    }
    return result;
}

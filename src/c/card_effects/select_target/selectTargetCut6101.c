#include "global.h"
#include "structs/CardEffectArgs.h"

// used only by cut card 6101 (Dark Mimic LV1); names from the Konami card id (YGOPRODeck)

s32 SelectTargetCut6101(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (!(args->sub_event == 3 && args->event == STANDBY_PHASE)) {
        result = 1;
    } else {
        result = (u16)SelectTargetGraveyardCard(args, target, args, target);
    }
    return result;
}

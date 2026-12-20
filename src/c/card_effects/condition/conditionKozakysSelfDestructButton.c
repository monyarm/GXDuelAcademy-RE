#include "global.h"
#include "structs/CardEffectArgs.h"

s32 ConditionKozakysSelfDestructButton(struct CardEffectArgs *args) {
    if (CARD_EFFECT_ARGS_EVENT_IS(args, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD) &&
        CARD_EFFECT_ARGS_SUB_EVENT_IS(args, 4)) {
        return 1;
    }
    return 0;
}

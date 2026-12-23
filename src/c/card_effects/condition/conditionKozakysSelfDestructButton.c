#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"

s32 ConditionKozakysSelfDestructButton(struct CardEffectArgs *args) {
    if (args->event == CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD) {
        if (args->sub_event == 4) return 1;
    }
    return 0;
}

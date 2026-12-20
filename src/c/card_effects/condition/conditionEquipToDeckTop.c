// flags: -O1
#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Horn of Light; Malevolent Nuzzler

s32 ConditionEquipToDeckTop(struct CardEffectArgs *args) {
    s32 result;
    if (!CARD_EFFECT_ARGS_IS(args, 4, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD)) {
        result = 1;
    } else {
        result = (u16)CanPayLifePoints(args->player, args->location, 500);
    }
    return result;
}

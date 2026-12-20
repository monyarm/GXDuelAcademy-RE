// flags: -O1
#include "global.h"
#include "structs/CardEffectArgs.h"

// name: low confidence, shared by Horn of Light; Malevolent Nuzzler

s32 ConditionEquipToDeckTop(struct CardEffectArgs *args) {
    s32 v0;
    if (!CARD_EFFECT_ARGS_IS(args, 4, CARD_EFFECT_EVENT_GRAVEYARD)) {
        v0 = 1;
    } else {
        v0 = (u16)CanPayLifePoints(args->player, args->location, 250 << 1);
    }
    return v0;
}

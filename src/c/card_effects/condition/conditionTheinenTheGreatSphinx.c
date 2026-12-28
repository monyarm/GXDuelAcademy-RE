#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTheinenTheGreatSphinx(struct CardEffectArgs *args, u32 target) {
    switch (args->event) {
        case CARD_EFFECT_EVENT_DESTROYED:
            if (CanPayLifePoints(args->player, args->location, 500) && ConditionCanActivate(args, target))
                return (u16)ConditionDeckHasMatch(args, target);
            break;
        case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
            return (u16)CanPayLifePoints(args->player, args->location, 500);
    }
    return 0;
}

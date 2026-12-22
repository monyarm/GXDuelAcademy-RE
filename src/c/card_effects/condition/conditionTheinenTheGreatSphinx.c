#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTheinenTheGreatSphinx(struct CardEffectArgs *args, u32 a1) {
    switch (args->event) {
        case CARD_EFFECT_EVENT_DESTROYED:
            if (CanPayLifePoints(args->player, args->location, 500) && ConditionCanActivate(args, a1))
                return (u16)ConditionDeckHasMatch(args, a1);
            break;
        case CARD_EFFECT_EVENT_SPECIAL_SUMMONED:
            return (u16)CanPayLifePoints(args->player, args->location, 500);
    }
    return 0;
}

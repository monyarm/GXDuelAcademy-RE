#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanPayLifePoints(u32 player, u32 location, u32 amount);
u16 ConditionGraveyardHasMonster(struct CardEffectArgs *args, u32 target);

s32 ConditionPayLpRevive(struct CardEffectArgs *args, u32 target) {
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_BATTERY_CHARGER:
            if (!CanPayLifePoints(args->player, args->location, 500)) return 0;
            break;
        case CARD_RE_FUSION:
        case CARD_FULFILLMENT_OF_THE_CONTRACT:
        case CARD_PREMATURE_BURIAL:
            if (!CanPayLifePoints(args->player, args->location, 800)) return 0;
            break;
        case CARD_AUTONOMOUS_ACTION_UNIT:
            if (!CanPayLifePoints(args->player, args->location, 1500)) return 0;
            break;
    }
    return ConditionGraveyardHasMonster(args, target);
}

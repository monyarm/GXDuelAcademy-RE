#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionKingsKnight(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if ((s32)CountCardInZones(CARD_QUEENS_KNIGHT, LOCATION_NONE, (u16)PLAYER_MASK(args->player),
                              ZONE_MASK_MONSTER, STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) <= 0) {
        result = 0;
    } else {
        result = (u16)ConditionGraveyardHasMonster(args, target);
    }
    return result;
}

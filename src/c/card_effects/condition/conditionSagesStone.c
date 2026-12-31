#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionSagesStone(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (CountFaceUpInZones(CARD_DARK_MAGICIAN_GIRL, (u16)PLAYER_MASK(args->player), ZONE_MASK_MONSTER, 1) ==
        0) {
        result = 0;
    } else {
        result = (u16)ConditionGraveyardHasMonster(args, target);
    }
    return result;
}

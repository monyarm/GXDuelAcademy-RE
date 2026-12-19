#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionKingsKnight(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if ((s32)CountCardInZones(CARD_QUEEN_S_KNIGHT, 255, (u16)(1 << (args->player)), 1, 14, 0) <= 0) {
        v0 = 0;
    } else {
        v0 = (u16)ConditionGraveyardHasMonster(args, a1);
    }
    return v0;
}

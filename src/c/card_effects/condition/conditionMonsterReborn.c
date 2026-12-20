#include "global.h"
#include "structs/CardEffectArgs.h"
#include "card_ids.h"

s32 ConditionMonsterReborn(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (CountCardInZones(CARD_CALL_OF_THE_DARK, 255, 3, 0x420, 0x106, 1) == 0) {
        v0 = (u16)ConditionGraveyardHasMonster(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

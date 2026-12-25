#include "global.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"

s32 ConditionForgivingMaiden(struct CardEffectArgs *args) {
    if (!(u16)CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location) ||
        CountEffectCandidates(args->player, CARD_ORD_5109, 0) <= 0)
        return 0;
    return 1;
}

#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionPrimalSeed(struct CardEffectArgs *args) {
    if ((!CountFaceUpMonstersOnField(CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING) &&
         !CountFaceUpMonstersOnField(CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END)) ||
        Duelist[args->player].removed_count <= 1u)
        return 0;
    return 1;
}

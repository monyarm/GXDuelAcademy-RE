#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

s32 ConditionTheCheerfulCoffin(struct CardEffectArgs *args) {
    s32 i;

    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];

        if (CARD_STATS_IS_MONSTER(GetCardStats(LOCATION_U8_CARD(location).card))) return 1;
    }
    return 0;
}

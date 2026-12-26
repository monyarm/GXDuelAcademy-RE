#include "global.h"
#include "structs/CurrentStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardEffectArgs.h"

s32 ConditionMetamorphosis(struct CardEffectArgs *args) {
    struct CurrentStats stats;
    s32 i;
    if (!ConditionCanActivate(args)) return 0;
    if (!IsTributingAllowed()) return 0;
    for (i = 0; i < 5; i++) {
        if (GetMonsterCardNumber(args->player, i) > card_total_number ||
            GetMonsterCardNumber(args->player, i) == 0)
            continue;
        GetCurrentMonsterStats(args->player, i, &stats, CURRENT_LEVEL);
        if (CountEffectCandidates(args->player, CARD_METAMORPHOSIS, stats.level) > 0) return 1;
    }
    return 0;
}

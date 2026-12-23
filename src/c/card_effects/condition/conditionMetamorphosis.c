#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/CardEffectArgs.h"

struct Off3
{
    u8 unk_0[3];
    u8 level:4;
    u8 unk_3_4:4;
    u8 unk_4[8];
};
s32 ConditionMetamorphosis(struct CardEffectArgs *args) {
    struct Off3 stats;
    s32 i;
    if (!ConditionCanActivate(args)) return 0;
    if (!IsTributingAllowed()) return 0;
    for (i = 0; i < 5; i++) {
        if (GetMonsterCardNumber(args->player, i) > card_total_number ||
            GetMonsterCardNumber(args->player, i) == 0)
            continue;
        F_080159B8(args->player, i, &stats, 16);
        if (CountEffectCandidates(args->player, CARD_METAMORPHOSIS, stats.level) > 0) return 1;
    }
    return 0;
}

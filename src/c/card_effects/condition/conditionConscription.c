#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionConscription(struct CardEffectArgs *args, u32 target) {
    s32 result;
    if (Duelist[OPPONENT(args->player)].deck_count != 0) {
        result = (u16)ConditionOnSummon(args, target);
    } else {
        result = 0;
    }
    return result;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionConscription(struct CardEffectArgs *args, u32 a1) {
    s32 result;
    if (Duelist[OPPONENT(args->player)].deck_count != 0) {
        result = (u16)ConditionOnSummon(args, a1);
    } else {
        result = 0;
    }
    return result;
}

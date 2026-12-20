#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionConscription(struct CardEffectArgs *args, u32 a1) {
    s32 v0;
    if (Duelist[OPPONENT(args->player)].deck_count != 0) {
        v0 = (u16)ConditionOnSummon(args, a1);
    } else {
        v0 = 0;
    }
    return v0;
}

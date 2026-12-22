#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionOpponentHandNotEmpty(struct CardEffectArgs *args) {
    if (Duelist[OPPONENT(args->player)].hand_count == 0) return 0;
    return (u16)CanPayLifePoints(args->player, args->location, 1000);
}

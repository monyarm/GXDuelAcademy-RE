#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionMindWipe(struct CardEffectArgs *args) {
    if ((u32)Duelist[OPPONENT(args->player)].hand_count == 0) return 0;
    if ((u32)Duelist[OPPONENT(args->player)].hand_count <= 3) return 1;
    return 0;
}

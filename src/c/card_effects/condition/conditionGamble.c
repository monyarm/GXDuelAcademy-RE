#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionGamble(struct CardEffectArgs *args, s32 target) {
    if ((u32)Duelist[OPPONENT(args->player)].hand_count >= 6 && (u32)Duelist[args->player].hand_count <= 2)
        return (u16)ConditionCanDraw(args, target);
    return 0;
}

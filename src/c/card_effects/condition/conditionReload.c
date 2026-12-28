#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionReload(struct CardEffectArgs *args, s32 target) {
    u32 count = Duelist[args->player].hand_count;
    if (count == 0 || (count == 1 && Duelist[args->player].hand[0] == args->location)) return 0;
    return (u16)ConditionCanDraw(args, target);
}

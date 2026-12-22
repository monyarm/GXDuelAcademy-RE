#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionARivalAppears(struct CardEffectArgs *args, s32 a1) {
    if (Duelist[args->player].hand_count == 0) return 0;
    return (u16)ConditionCanActivate(args, a1);
}

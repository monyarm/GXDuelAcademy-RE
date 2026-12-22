#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionRestructerRevolution(struct CardEffectArgs *args) {
    u8 count = Duelist[OPPONENT(args->player)].hand_count;
    return count != 0;
}

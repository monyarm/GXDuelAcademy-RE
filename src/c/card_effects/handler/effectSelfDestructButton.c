#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectSelfDestructButton(struct CardEffectArgs *args) {
    if (!args->negated) {
        QueueActionParams(PLAYER_ACTION(args->player, ACTION_DAMAGE), (u16)Duelist[args->player].life_points,
                          (u16)(Duelist[args->player].life_points >> 16));
        QueueActionParams(PLAYER_ACTION(!args->player, ACTION_DAMAGE),
                          (u16)Duelist[OPPONENT(args->player)].life_points,
                          (u16)(Duelist[OPPONENT(args->player)].life_points >> 16));
    }
    return 0;
}

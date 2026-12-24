#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 ConditionCanDraw(struct CardEffectArgs *args, struct CardEffectArgs *target);

/* at least 4 of the player's cards are removed from play and their Graveyard is empty */
u32 ConditionChaosGreed(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    if (Duelist[args->player].removed_count > 3u && (u16)Duelist[args->player].graveyard_count == 0)
        return ConditionCanDraw(args, target);
    return 0;
}

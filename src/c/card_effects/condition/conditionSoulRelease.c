#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u32 CanBanishFromGraveyard(u32 player);

u32 ConditionSoulRelease(struct CardEffectArgs *args) {
    if (!CanBanishFromGraveyard(args->player) || (!Duelist[0].graveyard_count && !Duelist[1].graveyard_count))
        return 0;
    return 1;
}

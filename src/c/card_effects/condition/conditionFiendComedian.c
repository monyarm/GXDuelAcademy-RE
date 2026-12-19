#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionFiendComedian(struct CardEffectArgs *args) {
    if (Duelist[1 - (args->player)].graveyard_count != 0) {
        return 1;
    } else {
        return 0;
    }
}

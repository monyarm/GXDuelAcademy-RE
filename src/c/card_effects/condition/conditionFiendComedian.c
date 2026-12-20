#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionFiendComedian(struct CardEffectArgs *args) {
    if (Duelist[OPPONENT(args->player)].graveyard_count != 0) {
        return 1;
    } else {
        return 0;
    }
}

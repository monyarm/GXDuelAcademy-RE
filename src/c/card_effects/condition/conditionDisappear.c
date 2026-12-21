#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionDisappear(struct CardEffectArgs *args) {
    if (CanBanishFromGraveyard(args->player) == 0) return 0;
    if (Duelist[OPPONENT(args->player)].graveyard_count != 0) return 1;
    return 0;
}

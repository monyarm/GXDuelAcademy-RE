#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionBattleDamage(struct CardEffectArgs *args) {
    if (Duelist[OPPONENT(args->player)].graveyard_count == 0) return 0;
    return (u16)CanBanishFromGraveyard(args->player);
}

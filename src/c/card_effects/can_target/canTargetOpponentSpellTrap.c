#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by #5246; Dust Tornado; Swarm of Locusts */
s32 CanTargetOpponentSpellTrap(struct CardEffectArgs *args, u16 target) {
    if (target == LOCATION_NONE) return 0;
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player) return 0;
    return (u16)CanTargetSpellTrap(args, target);
}

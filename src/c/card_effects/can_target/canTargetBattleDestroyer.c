#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by Kaiser Glider; Newdoria */
s32 CanTargetBattleDestroyer(struct CardEffectArgs *args, u16 target) {
    if (target == args->location || LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    return 1;
}

#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CanTarget4StarredLadybugOfDoom(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone == PLAYER_ZONE(CARD_EFFECT_ARGS_PLAYER_SHIFT(args) ^ 1, ZONE_MONSTER) &&
        LOCATION_CARD(target).face_up && LOCATION_CARD(target).level == 4) {
        return 1;
    } else {
        return 0;
    }
}

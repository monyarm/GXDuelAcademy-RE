#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionElementalHeroBubbleman(struct CardEffectArgs *args, u32 target) {
    s32 i;
    for (i = 0; i <= ZONE_FIELD; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
            location != args->location)
            return 0;
    }
    if (Duelist[args->player].hand_count) return 0;
    return (u16)ConditionCanDraw(args, target);
}

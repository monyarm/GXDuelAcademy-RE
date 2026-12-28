#include "global.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionCardOfSanctity(struct CardEffectArgs *args, u32 target) {
    s32 i;
    if (!ConditionCanDraw(args, target)) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        if (Duelist[args->player].hand[i] != args->location) return 1;
    }
    for (i = 0; i <= ZONE_FIELD; i++) {
        u32 player = args->player;
        u32 location = TargetSelect.field[player][i];
        if (location != LOCATION_NONE && location != args->location &&
            !IS_TOKEN_SLOT(LOCATION_SLOT(location)))
            return 1;
    }
    return 0;
}

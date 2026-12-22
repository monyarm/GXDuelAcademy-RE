#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionOrderToCharge(struct CardEffectArgs *args) {
    s32 i;
    for (i = 0; i < 5; i++) {
        u32 player = OPPONENT(args->player);
        if (TargetSelect.field[player][i] != LOCATION_NONE) return 1;
    }
    return 0;
}

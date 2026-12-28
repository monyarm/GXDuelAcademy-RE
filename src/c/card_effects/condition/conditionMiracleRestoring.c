#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionMiracleRestoring(struct CardEffectArgs *args, u32 target) {
    s32 counters = 0;
    s32 i;
    for (i = 0; i < 10; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
            counters += LOCATION_U8_CARD(location).spell_counters;
            if (counters > 1) return (u16)ConditionGraveyardHasMonster(args, target);
        }
    }
    return 0;
}

#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionNonAggressionArea(struct CardEffectArgs *args, u32 target) {

    if (DUEL_FIELD->select.turn_player == args->player && DUEL_FIELD->select.phase == PHASE_STANDBY) {
        return (u16)ConditionHandNotEmpty(args, target);
    } else {
        return 0;
    }
}

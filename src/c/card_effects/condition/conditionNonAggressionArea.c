#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 ConditionNonAggressionArea(struct CardEffectArgs *args, u32 a1) {

    if (DUEL_FIELD->select.unk_1E_1 == args->player && DUEL_FIELD->select.unk_1E_2 == 1) {
        return (u16)ConditionHandNotEmpty(args, a1);
    } else {
        return 0;
    }
}

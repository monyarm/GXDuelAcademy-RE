#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetDeclareType(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            SetTargetSelectRequest(args->player, REQUEST_TYPE, 0, 0);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            AddEffectTarget(args, DUEL_FIELD->select.answers[0]);
            EffectContext.select_target_step++;
            return 0;
    }
    return 1;
}

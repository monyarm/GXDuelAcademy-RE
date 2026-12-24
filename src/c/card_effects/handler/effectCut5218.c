#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 EffectCut5218(struct CardEffectArgs *args) {
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                SetTargetSelectRequest(args->player, 6, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                args->targets[0] = DUEL_FIELD->select.answer;
                SetTargetSelectRequest(OPPONENT(args->player), 6, 0, 0);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                args->targets[1] = DUEL_FIELD->select.answer;
                return 100;
        }
    }
    return 0;
}

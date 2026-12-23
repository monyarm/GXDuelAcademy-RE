#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 F_0806CB30(u32 player, u32 owner, u32 token);
s32 EffectCobraJar(struct CardEffectArgs *args, u32 target) {
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionCanActivate(args, target)) return 0;
                if (CountEmptyFieldSlots(OPPONENT(args->player)) <= 0) return 0;
                EffectContext.unk_7C7[0] = 1;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_127:
                if (EffectContext.unk_7C7[0] == 0) break;
                if (F_0806CB30(args->player, args->player, 7)) goto next;
                break;
            case EFFECT_HANDLER_STEP_126:
                if (EffectContext.unk_7C7[0]) return EFFECT_HANDLER_STEP_127;
                break;
            next:
                EffectContext.unk_7C7[0]--;
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}

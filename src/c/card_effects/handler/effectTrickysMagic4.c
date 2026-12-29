#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "tokens.h"

s32 ConditionCanActivate(struct CardEffectArgs *args, u32 target);
s32 CountMonsters(s32);
s32 CountEmptyFieldSlots(s32);
s32 SummonTokenInPosition(s32, s32, enum Token, s32);

/* Tricky's Magic 4: one Tricky Token (13) for each monster of the opponent */
enum EffectHandlerStep EffectTrickysMagic4(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (!ConditionCanActivate(args, target)) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            EffectContext.handler_counter = CountMonsters(OPPONENT(args->player));
            if (CountEmptyFieldSlots(args->player) < EffectContext.handler_counter)
                return EFFECT_HANDLER_STEP_DONE;
            EffectContext.handler_step--;
        case 127:
            if (EffectContext.handler_counter == 0) return EFFECT_HANDLER_STEP_DONE;
            if (!SummonTokenInPosition(args->player, args->player, TOKEN_TRICKY, 1))
                return EFFECT_HANDLER_STEP_DONE;
            EffectContext.handler_counter--;
            return 126;
        case 126:
            if (EffectContext.handler_counter) return 127;
    }
}

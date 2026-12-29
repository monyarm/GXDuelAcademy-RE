#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

enum EffectHandlerStep EffectNeedleBall(struct CardEffectArgs *args)
{
    char text[128];
    if (args->player) {
        if ((u32)Duelist[0].life_points <= 999 && (u32)Duelist[1].life_points > 2000) {
            PayLifePoints(args->player, 2000);
            InflictDamage(OPPONENT(args->player), 1000);
        }
    } else {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                ReplaceNumberInTemplate(text, str_will_you_pay_6_d_7_lp, 2000);
                AskYesOrNoQuestion(text);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (PromptState.answer) {
                    PayLifePoints(args->player, 2000);
                    InflictDamage(OPPONENT(args->player), 1000);
                }
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return 0;
}

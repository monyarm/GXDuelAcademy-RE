#include "global.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

enum EffectHandlerStep EffectCardOfSafeReturn(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return 0;
    if (args->origin == ORIGIN_FACE_UP) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (Duelist[args->player].deck_count) {
                    AskYesOrNoQuestion(str_will_you_draw_a_card);
                    return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                if (PromptState.answer) DrawCards(args->player, 1);
                break;
        }
    }
    return 0;
}

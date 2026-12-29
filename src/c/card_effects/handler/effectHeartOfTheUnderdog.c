#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void QueueActionParam(Action16 action, u16 param);
enum EffectHandlerStep EffectHeartOfTheUnderdog(struct CardEffectArgs *args)
{
    if (!args->negated)
        if (args->event == DRAW_PHASE && args->origin == ORIGIN_FACE_UP) {
            switch (EffectContext.handler_step) {
                case EFFECT_HANDLER_STEP_START:
                    AskYesOrNoQuestion(str_will_you_draw_again);
                    return EFFECT_HANDLER_STEP_127;
                case EFFECT_HANDLER_STEP_127:
                    if (PromptState.answer) {
                        QueueHighlightCard(args->player, args->event_value);
                        if (EffectContext.chain.length > 1u) DrawCards(args->player, 1);
                        else DUEL_FIELD->select.phase_state = 1;
                    }
                    break;
            }
        }
    return 0;
}

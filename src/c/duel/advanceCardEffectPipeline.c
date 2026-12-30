#include "global.h"
#include "game/link_duel.h"
#include "structs/DuelEngine.h"

s32 QueueDuelCommand(u16 command, const void *data, u32 size);
s32 QueueDuelCommandNoArgs(u16 command);
s32 QueueDuelCommandThreeArgs(u16 command, u16 a, u16 b, u16 c);
u16 PromptEffectQuestion(void);
u16 InvokeCardEffectCost(void);
u16 InvokeCardEffectSelectTarget(void);
u16 InvokeCardEffectHandler(void);
s32 PromptChainResponse(void);
s32 IsChainShown(void);

/* runs what the other GBA asked for and answers when it is done; 0 if there is nothing to do */
s32 AdvanceCardEffectPipeline(void) {
    if (DuelEngine.question_asked && !DuelEngine.end_duel_received) {
        if (PromptEffectQuestion()) {
            DuelEngine.question_asked = 0;
            QueueDuelCommandThreeArgs(DUEL_COMMAND_ANSWER, DuelEngine.question_answer,
                                      DuelEngine.question_extra_1, DuelEngine.question_extra_2);
        }
        return 1;
    }
    if (DuelEngine.cost_asked) {
        if (InvokeCardEffectCost()) {
            DuelEngine.cost_asked = 0;
            DuelEngine.effect.player = 1;
            QueueDuelCommand(DUEL_COMMAND_COST_PAID, &DuelEngine.effect, sizeof(DuelEngine.effect));
        }
        return 1;
    }
    if (DuelEngine.select_target_asked) {
        if (InvokeCardEffectSelectTarget()) {
            DuelEngine.select_target_asked = 0;
            QueueDuelCommand(DUEL_COMMAND_TARGETS_SELECTED, &DuelEngine.effect, sizeof(DuelEngine.effect));
        }
        return 1;
    }
    if (DuelEngine.chain_response_asked && !DuelEngine.end_duel_received) {
        if (PromptChainResponse()) DuelEngine.chain_response_asked = 0;
        return 1;
    }
    if (DuelEngine.handler_asked) {
        if (InvokeCardEffectHandler()) {
            DuelEngine.handler_asked = 0;
            QueueDuelCommandNoArgs(DUEL_COMMAND_EFFECT_RESOLVED);
        }
        return 1;
    }
    if (DuelEngine.chain_hide_pending) {
        if (!IsChainShown()) {
            DuelEngine.chain_hide_pending = 0;
            QueueDuelCommandNoArgs(DUEL_COMMAND_CHAIN_SHOWN);
        }
        return 1;
    }
    return 0;
}

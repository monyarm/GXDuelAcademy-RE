#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectCut5118(struct CardEffectArgs *args, u32 target)
{
    u8 location = args->targets[0];
    s32 slots = 0;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START: {
                s32 count;
                if (args->target_count == 1 && CanTargetCut5118(args, args->targets[0])) {
                    EffectContext.handler_value = GetMonsterCardNumber(location, slots);
                    slots = CountEmptyFieldSlots(args->player);
                    count = CountEffectCandidates(args->player, CARD_ORD_5118, EffectContext.handler_value);
                    if (count && slots >= count && !args->player) return EFFECT_HANDLER_STEP_127;
                }
                break;
            }
            case EFFECT_HANDLER_STEP_127:
                AskYesOrNoQuestion(str_will_you_special_summon_a_fusion_materia);
                return EFFECT_HANDLER_STEP_126;
            case EFFECT_HANDLER_STEP_126:
                if (!PromptState.answer) break;
                EffectContext.handler_counter =
                    CountEffectCandidates(args->player, CARD_ORD_5118, EffectContext.handler_value);
            case EFFECT_HANDLER_STEP_124:
                return EFFECT_HANDLER_STEP_125;
            case EFFECT_HANDLER_STEP_125:
                if (EffectContext.handler_counter) {
                    EffectContext.handler_counter--;
                    return EFFECT_HANDLER_STEP_124;
                }
                break;
        }
    }
    return 0;
}

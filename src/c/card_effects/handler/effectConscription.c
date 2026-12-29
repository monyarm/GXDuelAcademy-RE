#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

u16 ConditionConscription(struct CardEffectArgs *args, u32 target);
enum EffectHandlerStep EffectConscription(struct CardEffectArgs *args, u32 target)
{
    s32 card = Duelist[OPPONENT(args->player)].deck[0];
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionConscription(args, target)) return 0;
                QueueShowSummonFromHand(args->player, card);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (CanBeNormalSummoned(card)) {
                    RecordSpecialSummonAskPosition(args->player, card, 1, 0);
                    return EFFECT_HANDLER_STEP_10;
                } else {
                    MoveCardToHand(args->player, card, args->location);
                    return EFFECT_HANDLER_STEP_10;
                }
        }
    }
    return 0;
}

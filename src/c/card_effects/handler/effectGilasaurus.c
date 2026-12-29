#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectGilasaurus(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (CountEffectCandidates(OPPONENT(args->player), CARD_CALL_OF_THE_HAUNTED, 0) &&
                    CanPlayerSpecialSummon(OPPONENT(args->player)) &&
                    CountEmptyFieldSlots(OPPONENT(args->player))) {
                    SetTargetSelectRequest(OPPONENT(args->player), REQUEST_GILASAURUS, 0, 0);
                    return EFFECT_HANDLER_STEP_127;
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                if (DUEL_FIELD->select.answers[0]) {
                    SetTargetSelectRequest(OPPONENT(args->player), REQUEST_MONSTER_TO_SUMMON,
                                           LOCATION_CARD(args->location).card, 0);
                    return EFFECT_HANDLER_STEP_126;
                }
                break;
            case EFFECT_HANDLER_STEP_126:
                RecordSpecialSummonAskPosition(OPPONENT(args->player), DUEL_FIELD->select.answers[0], 1, 4);
                return EFFECT_HANDLER_STEP_125;
        }
    }
    return 0;
}

#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectCut5133(struct CardEffectArgs *args, struct CardEffectArgs *negated)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!Duelist[OPPONENT(args->player)].hand_count) return EFFECT_HANDLER_STEP_126;
                SetTargetSelectRequest(OPPONENT(args->player), 26, 0, 0);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (DUEL_FIELD->select.answers[0]) break;
                EffectContext.handler_step--;
            case EFFECT_HANDLER_STEP_126:
                if (negated == 0) break;
                if (CARD_STATS_RACE(card_stats[LOCATION_CARD(negated->location).card]) == TYPE_SPELL) {
                    QueueActionParams(PLAYER_ACTION(args->player, ACTION_NEGATE), 1, 0);
                    if ((u32)LOCATION_SLOT(LOCATION_CARD(negated->location).zone) <= ZONE_FIELD)
                        DestroyCard(args->player, negated->location, args->location);
                }
                return EFFECT_HANDLER_STEP_100;
        }
    }
    return 0;
}

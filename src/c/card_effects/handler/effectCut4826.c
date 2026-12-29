#include "global.h"
#include "card_ids.h"
#include "structs/CardEffect.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

void CopyData(void *dst, const void *src, u32 size);

/* takes over the effect of the Spell Card it answers, for this card's player */
enum EffectHandlerStep EffectCut4826(struct CardEffectArgs *args, struct CardEffectArgs *target)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
        CopyData(&EffectContext.borrowed_effect, target, sizeof(struct CardEffectArgs));
        EffectContext.borrowed_effect.player = OPPONENT(EffectContext.borrowed_effect.player);
        EffectContext.borrowed_handler =
            card_effect_table[FindCardEffect(LOCATION_CARD(EffectContext.borrowed_effect.location).card)]
                .handler;
    }
    switch (card_number_to_id[LOCATION_CARD(target->location).card]) {
        case CARD_MOOYAN_CURRY:
        case CARD_RED_MEDICINE:
        case CARD_GOBLINS_SECRET_REMEDY:
        case CARD_SOUL_OF_THE_PURE:
        case CARD_DIAN_KETO_THE_CURE_MASTER:
        case CARD_SPARKS:
        case CARD_HINOTAMA:
        case CARD_FINAL_FLAME:
        case CARD_OOKAZI:
        case CARD_GRACEFUL_CHARITY:
        case CARD_BLUE_MEDICINE:
        case CARD_RAIMEI:
        case CARD_POT_OF_GREED:
        case CARD_THE_CHEERFUL_COFFIN:
        case CARD_RESTRUCTER_REVOLUTION:
        case CARD_CONFISCATION:
        case CARD_DELINQUENT_DUO:
        case CARD_PAINFUL_CHOICE:
            EffectContext.handler_step = EffectContext.borrowed_handler(&EffectContext.borrowed_effect, NULL);
            if (EffectContext.handler_step == 0) {
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_NEGATE), 1, 0);
                break;
            }
            return EffectContext.handler_step;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

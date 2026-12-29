#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

void OnAttackNegated(u32 location);
void GainLifePoints(u32 player, u32 amount);

/* negates the attack of the opponent's monster; Magic Cylinder deals its ATK as damage, Draining Shield gives it as
   Life Points */
enum EffectHandlerStep EffectNegateAttackLp(struct CardEffectArgs *args)
{
    if (LOCATION_SLOT(LOCATION_CARD(args->event_value).zone) != ZONE_MONSTER ||
        LOCATION_PLAYER(LOCATION_CARD(args->event_value).zone) != OPPONENT(args->player))
        return EFFECT_HANDLER_STEP_DONE;
    if (!LOCATION_CARD(args->event_value).face_up) return EFFECT_HANDLER_STEP_DONE;
    OnAttackNegated(args->event_value);
    QueueActionParams(PLAYER_ACTION(args->player, ACTION_NEGATE_ATTACK), args->event_value, 0);
    switch (card_number_to_id[LOCATION_CARD(args->event_value).card]) {
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
        case CARD_ELEMENT_DRAGON:
            QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->event_value,
                              CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
    }
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_MAGIC_CYLINDER:
            InflictDamage(OPPONENT(args->player), LOCATION_CARD(args->event_value).atk);
            break;
        case CARD_DRAINING_SHIELD:
            GainLifePoints(args->player, LOCATION_CARD(args->event_value).atk);
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

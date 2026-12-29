#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectOnBattleDestroy(struct CardEffectArgs *args)
{
    s32 location = args->event_value;
    u16 damage = args->event_value_2;
    if (location != LOCATION_NONE) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_GUARDIAN_ANGEL_JOAN:
                GainLifePoints(args->player, GetOriginalAtk(location));
                break;
            case CARD_KA_2_DES_SCISSORS:
            case CARD_NEEDLE_BURROWER:
                InflictDamage(OPPONENT(args->player), LOCATION_CARD(location).level * 500);
                break;
            case CARD_ABSORBING_KID_FROM_THE_SKY:
                GainLifePoints(args->player, LOCATION_CARD(location).level * 300);
                break;
            case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
            case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
                InflictDamage(OPPONENT(args->player), damage);
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}

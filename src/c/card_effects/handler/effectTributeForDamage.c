#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTributeForDamage(struct CardEffectArgs *args)
{
    s32 damage = 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_CASTLE_GATE:
            QueueUseOncePerTurnEffect(args->location);
        case CARD_CATAPULT_TURTLE:
        case CARD_SPIRITUAL_FIRE_ART_KURENAI:
            damage = TARGETS_AS_NUMBER(args, 0);
            break;
        case CARD_CANNON_SOLDIER:
        case CARD_WOODLAND_SPRITE:
        case CARD_TOON_CANNON_SOLDIER:
        case CARD_ULTIMATE_BASEBALL_KID:
            damage = 500;
            break;
        case CARD_GRAVEKEEPERS_CANNONHOLDER:
            damage = 700;
            break;
        case CARD_ANTI_AIRCRAFT_FLOWER:
        case CARD_MAN_THRO_TRO:
            damage = 800;
            break;
    }
    InflictDamage(OPPONENT(args->player), damage);
    return EFFECT_HANDLER_STEP_DONE;
}

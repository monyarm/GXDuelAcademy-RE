#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CostPayLp(struct CardEffectArgs *args) {
    s32 cost = 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_BATTERY_CHARGER:
        case CARD_RETURN_ZOMBIE:
            cost = 500;
            break;
        case CARD_GEAR_GOLEM_THE_MOVING_FORTRESS:
        case CARD_PREMATURE_BURIAL:
        case CARD_RE_FUSION:
        case CARD_FULFILLMENT_OF_THE_CONTRACT:
            cost = 800;
            break;
        case CARD_MONSTER_EYE:
        case CARD_TOON_WORLD:
        case CARD_SEVEN_TOOLS_OF_THE_BANDIT:
        case CARD_CONFISCATION:
        case CARD_DELINQUENT_DUO:
        case CARD_ORD_5011:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
        case CARD_REVERSAL_OF_GRAVES:
        case CARD_ORD_5535:
        case CARD_MAGICAL_SCIENTIST:
        case CARD_SYSTEM_DOWN:
            cost = 1000;
            break;
        case CARD_AUTONOMOUS_ACTION_UNIT:
            cost = 1500;
            break;
        case CARD_INJECTION_FAIRY_LILY:
        case CARD_FINAL_COUNTDOWN:
            cost = 2000;
            break;
        case CARD_GALE_DOGRA:
            cost = 3000;
            break;
        case CARD_CYBER_STEIN:
            cost = 5000;
            break;
    }
    if (cost > 0) PayLifePoints(args->player, cost);
    return 1;
}

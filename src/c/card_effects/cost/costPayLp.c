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
        case CARD_GALE_DOGRA + 245:
        case CARD_PREMATURE_BURIAL:
        case CARD_RE_FUSION:
        case CARD_RE_FUSION - 1:
            cost = 800;
            break;
        case CARD_CYBER_STEIN - 18:
        case CARD_INJECTION_FAIRY_LILY - 233:
        case CARD_DELINQUENT_DUO - 38:
        case CARD_DELINQUENT_DUO - 1:
        case CARD_DELINQUENT_DUO:
        case CARD_PREMATURE_BURIAL + 45:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END - 500:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END - 325:
        case CARD_MAGICAL_SCIENTIST:
        case CARD_BATTERY_CHARGER + 86:
            cost = 1000;
            break;
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END - 254:
            cost = 1500;
            break;
        case CARD_INJECTION_FAIRY_LILY:
        case CARD_MAGICAL_SCIENTIST + 131:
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

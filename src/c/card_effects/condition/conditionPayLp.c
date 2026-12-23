#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanPayLifePoints(u32 player, u32 location, u32 amount);
s32 CanBanishFromGraveyard(u32 player);

u16 ConditionPayLp(struct CardEffectArgs *args) {
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ORD_5535:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
            return CanPayLifePoints(args->player, args->location, 1000);
        case CARD_SYSTEM_DOWN:
            if (CanPayLifePoints(args->player, args->location, 1000))
                return CanBanishFromGraveyard(args->player);
            break;
        case CARD_FINAL_COUNTDOWN:
            return CanPayLifePoints(args->player, args->location, 2000);
    }
    return 0;
}

#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// name: low confidence, shared by Cyber-Stein; Gale Dogra; Magical Scientist; Monster Eye
s32 ConditionPayLpFusionDeck(struct CardEffectArgs *args, u32 target) {
    if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card], 0))
        return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_MONSTER_EYE:
            return (u16)CanPayLifePoints(args->player, args->location, 1000);
        case CARD_CYBER_STEIN:
            if (!(u16)ConditionOnSummon(args, target)) return 0;
            return (u16)CanPayLifePoints(args->player, args->location, 5000);
        case CARD_GALE_DOGRA:
            return (u16)CanPayLifePoints(args->player, args->location, 3000);
        case CARD_MAGICAL_SCIENTIST:
            if (!(u16)ConditionOnSummon(args, target)) return 0;
            return (u16)CanPayLifePoints(args->player, args->location, 1000);
    }
    return 0;
}

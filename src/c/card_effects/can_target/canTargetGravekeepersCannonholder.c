#include "global.h"
#include "card_ids.h"
#include "card_predicates/gravekeepers_cannonholder_tribute_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetGravekeepersCannonholder(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone == PLAYER_ZONE(args->player, ZONE_MONSTER)) {
        switch (card_number_to_id[LOCATION_CARD(target).card]) {
            GRAVEKEEPERS_CANNONHOLDER_TRIBUTE_CASES
            return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
        }
    }
    return 0;
}

#include "global.h"
#include "card_ids.h"
#include "card_predicates/ninja_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetNinjitsuArtOfDecoy(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_CARD(target).zone == PLAYER_ZONE(args->player, ZONE_MONSTER) &&
        LOCATION_CARD(target).face_up) {
        switch (card_number_to_id[LOCATION_CARD(target).card]) {
            NINJA_CASES
            return 1;
        }
    }
    return 0;
}

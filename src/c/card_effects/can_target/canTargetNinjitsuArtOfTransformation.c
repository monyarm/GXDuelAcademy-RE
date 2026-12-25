#include "global.h"
#include "card_ids.h"
#include "card_predicates/ninja_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetNinjitsuArtOfTransformation(struct CardEffectArgs *args, u16 target) {
    if (LOCATION_PLAYER(LOCATION_CARD(target).zone) == args->player &&
        LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up) {
        switch (card_number_to_id[LOCATION_CARD(target).card]) {
            NINJA_CASES
            return (u16)CanTributeCard(target, TRIBUTE_FOR_EFFECT, args->location);
        }
    }
    return 0;
}

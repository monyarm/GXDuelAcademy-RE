#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

// name: low confidence, shared by #4268; #4889; Cannon Soldier; Catapult Turtle; Man-Thro' Tro'; Monster Gate

s32 ConditionHasTribute(struct CardEffectArgs *args) {
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_ORD_4268:
            if (!CountOtherTributableMonsters(args->player, args->location, TRIBUTE_FOR_EFFECT,
                                              args->location))
                return 0;
            return 1;
        case CARD_ORD_4889:
            if (!CountOtherTributableMonsters(OPPONENT(args->player), LOCATION_NONE, TRIBUTE_FOR_EFFECT,
                                              args->location))
                return 0;
            break;
    }
    if (!CountOtherTributableMonsters(args->player, LOCATION_NONE, TRIBUTE_FOR_EFFECT, args->location))
        return 0;
    return 1;
}

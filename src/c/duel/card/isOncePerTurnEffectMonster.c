#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/Duelist.h"

s32 IsOncePerTurnEffectMonster(s32 location) {
    switch (card_number_to_id[LOCATION_CARD(location).card]) { // clang-format off
        #include "card_predicates/is_once_per_turn_effect_monster_cases.inc"
        return 1;
    } // clang-format on
    return 0;
}

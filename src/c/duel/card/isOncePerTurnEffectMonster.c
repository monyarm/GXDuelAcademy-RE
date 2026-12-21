#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_ids.h"
#include "structs/Duelist.h"
#include "card_predicates/is_once_per_turn_effect_monster_cases.inc"

s32 IsOncePerTurnEffectMonster(s32 location) {
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        IS_ONCE_PER_TURN_EFFECT_MONSTER_CASES
        return 1;
    }
    return 0;
}

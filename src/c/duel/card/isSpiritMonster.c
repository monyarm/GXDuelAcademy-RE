#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/is_spirit_monster_cases.inc"

s32 IsSpiritMonster(u16 card) {
    switch (card_number_to_id[card]) {
        IS_SPIRIT_MONSTER_CASES
        return 1;
    }
    return 0;
}

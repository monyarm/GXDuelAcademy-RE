#include "global.h"
#include "game/card.h"
#include "card_ids.h"

s32 IsFlipEffectMonster(u16 card) {
    switch (card_number_to_id[card]) {
#include "card_predicates/is_flip_effect_monster_cases.inc"
        return 1;
    }
    return 0;
}

#include "global.h"
#include "game/card.h"
#include "card_ids.h"

extern u16 card_number_to_id[];

s32 IsUnionMonster(u16 card) {
#include "card_predicates/is_union_monster.inc"
}

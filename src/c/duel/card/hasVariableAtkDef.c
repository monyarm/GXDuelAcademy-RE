#include "global.h"
#include "game/card.h"
#include "card_ids.h"
#include "card_predicates/has_variable_atk_def_cases.inc"

s32 HasVariableAtkDef(u16 card) {
    switch (card_number_to_id[card]) {
        HAS_VARIABLE_ATK_DEF_CASES
        return 1;
    }
    return 0;
}

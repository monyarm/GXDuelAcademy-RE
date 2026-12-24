#include "global.h"
#include "card_ids.h"
#include "card_predicates/ojama_trio_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* Ojama Green, Yellow and Black all on the field (one bit each) */
s32 ConditionOjamaDeltaHurricane(struct CardEffectArgs *args) {
    u16 found = 0;
    s32 i;
    u8 location;
    SWITCH_CARDS_IN_ZONES(i, location, args->player, ZONE_MONSTER, ZONE_MONSTER + 4) {
        OJAMA_TRIO_MARK_CASES(found)
    }
    if (found == OJAMA_TRIO_ALL) return 1;
    return 0;
}

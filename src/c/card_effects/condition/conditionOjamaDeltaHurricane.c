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
    for (i = 0; i <= 4; i++) {
        u8 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE) {
            u32 slot = LOCATION_SLOT(location);
            if (!IS_TOKEN_SLOT(slot)) {
                switch (card_number_to_id[LOCATION_U8_CARD(location).card]) { OJAMA_TRIO_MARK_CASES(found) }
            }
        }
    }
    if (found == OJAMA_TRIO_ALL) return 1;
    return 0;
}

#include "global.h"
#include "structs/TextState.h"
#include "card_ids.h"
#include "card_predicates/gate_guardian_material_cases.inc"
#include "game/duel.h"
#include "structs/DuelField.h"
extern const u16 card_number_to_id[];

/* 1 if the set of targets holds each of the cards with the ids 4377, 4378 and 4379 (cut) face-up */
s32 HasAllThreeCutCards(s32 set) {
    u16 found = 0;
    s32 i;
    u8 location;

    SWITCH_CARDS_IN_ZONES_IF(i, location, set, ZONE_MONSTER, ZONE_MONSTER + 4,
                             LOCATION_U8_CARD(location).face_up) {
        GATE_GUARDIAN_MATERIAL_MARK_CASES(found)
    }
    if (found == GATE_GUARDIAN_MATERIAL_ALL) return 1;
    return 0;
}

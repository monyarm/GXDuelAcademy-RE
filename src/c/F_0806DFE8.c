#include "global.h"
#include "structs/TextState.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"
extern const u16 card_number_to_id[];

/* 1 if the set of targets holds each of the cards with the ids 4377, 4378 and 4379 (cut) face-up */
s32 F_0806DFE8(s32 set) {
    u16 found = 0;
    s32 i;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[set][i];

        if (location == 255) continue;
        if ((u32)(LOCATION_SLOT(location) - 100) <= 26) continue;
        if (!LOCATION_U8_CARD(location).face_up) continue;
        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_ORD_4377:
                found |= 1;
                break;
            case CARD_ORD_4378:
                found |= 2;
                break;
            case CARD_ORD_4379:
                found |= 4;
                break;
        }
    }
    if (found == 7) return 1;
    return 0;
}

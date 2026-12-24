#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"

extern const u16 card_number_to_id[];

/* how many face-up copies of a card a player has on the field if all are in the same position: negative
   for defense position, 0 if they differ */
s32 CountCopiesInOnePosition(s32 player, s32 card) {
    s32 count = 0;
    s32 same = 1;
    s32 defense = 0;
    s32 i;

    for (i = 0; i < 5 && same; i++) {
        u32 location = DUEL_FIELD->select.field[player][i];

        if (location == LOCATION_NONE) continue;
        if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) continue;
        if (!LOCATION_U8_CARD(location).face_up) continue;
        if (card_number_to_id[LOCATION_U8_CARD(location).card] != card) continue;
        if (same && count == 0) defense = LOCATION_U8_CARD(location).defense_position;
        if (LOCATION_U8_CARD((u8)location).defense_position != defense) {
            same = 0;
            count = 0;
        } else count++;
    }
    if (same) {
        if (defense) return -count;
        return count;
    }
    return 0;
}

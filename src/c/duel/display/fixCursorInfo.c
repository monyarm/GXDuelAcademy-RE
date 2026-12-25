#include "global.h"
#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

/* on: the bottom of the field shows this card, wherever the cursor is */
void FixCursorInfo(u32 location, u16 on) {
    DuelState.info_fixed = on;
    if (on == 0) {
        DuelFieldState.info_card = LOCATION_NONE;
        DuelFieldState.flags &= ~(FIELD_INFO_LOADED | FIELD_INFO_FIXED);
    } else {
        DuelFieldState.info_card = location;
        DuelFieldState.flags =
            (DuelFieldState.flags & ~(FIELD_INFO_LOADED | FIELD_INFO_CLEARED)) | FIELD_INFO_FIXED;
    }
    DuelFieldState.info_kept = 0;
}

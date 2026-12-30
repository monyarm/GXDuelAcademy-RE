#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

void MoveFieldCursor(void);
u16 GetCursorPlace(void);
u8 GetCardAtPlace(u16 place);

/* lets the player move the cursor over the whole field; 1 once A is pressed (TargetSelect.picked_place and, where a
   card lies, picked_location) */
s32 PickFieldPlace(void) {
    u16 keys = SysState.keys_pressed;

    if (DuelFieldState.activity != FIELD_ACTIVITY_NONE) return 0;
    DuelFieldState.flags |= FIELD_CURSOR_SHOWN;
    MoveFieldCursor();
    if (keys & KEY_A) {
        u16 place = GetCursorPlace();
        u8 location = GetCardAtPlace(place);

        if (location != LOCATION_NONE) {
            DUEL_FIELD->select.picked_location = location;
            DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
        } else {
            DUEL_FIELD->select.picked_location = LOCATION_NONE;
        }
        DUEL_FIELD->select.picked_place = place;
        return 1;
    }
    return 0;
}

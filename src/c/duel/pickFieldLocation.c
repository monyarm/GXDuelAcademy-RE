#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
#include "game/duel.h"
void MoveFieldCursorWithin(u32 mask);
u32 GetCursorPlace(void);
u32 CardAtPlace(u32 place) asm("GetCardAtPlace");

/* lets the player move the cursor over the zones of the mask; 1 once a card is picked (TargetSelect.picked_location) */
s32 PickFieldLocation(u32 mask) {
    u16 keys = SysState.keys_pressed;

    if (DuelFieldState.unk_0_1 == 0) {
        DuelFieldState.flags |= FIELD_CURSOR_SHOWN;
        MoveFieldCursorWithin(mask);
        if (keys & KEY_A) {
            u16 place = GetCursorPlace();
            u8 location = CardAtPlace(place);

            if (location != LOCATION_NONE) {
                DUEL_FIELD->select.picked_location = location;
                DuelFieldState.flags &= 0xFCFF;
                return 1;
            }
            DUEL_FIELD->select.picked_location = LOCATION_NONE;
            DUEL_FIELD->select.picked_place = place;
        }
    }
    return 0;
}

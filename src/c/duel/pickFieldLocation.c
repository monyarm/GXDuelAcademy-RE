#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
#include "game/duel.h"
void F_0809366C(u32 mask);
u32 F_08008CF4(void); /* the cursor's place */
u32 CardAtPlace(u32 place) asm("GetCardAtPlace");

/* lets the player move the cursor over the zones of the mask; 1 once a card is picked (TargetSelect.picked_location) */
s32 PickFieldLocation(u32 mask) {
    u16 keys = SysState.keys_pressed;

    if (DuelFieldState.unk_0_1 == 0) {
        DuelFieldState.flags |= FIELD_CURSOR_SHOWN;
        F_0809366C(mask);
        if (keys & KEY_A) {
            u16 place = F_08008CF4();
            u8 location = CardAtPlace(place);

            if (location != LOCATION_NONE) {
                DUEL_FIELD->select.picked_location = location;
                DuelFieldState.flags &= 0xFCFF;
                return 1;
            }
            DUEL_FIELD->select.picked_location = LOCATION_NONE;
            DUEL_FIELD->select.unk_56 = place;
        }
    }
    return 0;
}

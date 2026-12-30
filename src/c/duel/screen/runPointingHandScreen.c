#include "global.h"
#include "structs/DuelFieldState.h"
#include "game/field.h"
#include "game/select_place.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "structs/SaveData.h"

void DrawPointingHand(u8 kind, u8 player, u8 zone, u8 index, u16 frame);

/* puts the cursor on a card and the pointing hand over it, and waits a moment if it has to blink there */
void RunPointingHandScreen(void) {
    u8 kind = SCREEN_PARAM_LOW() & 1;
    u32 blinks = (SCREEN_PARAM_LOW() & 2) >> 1;
    u32 to = SCREEN_PARAM_HIGH();
    u8 at = to;
    u8 player = LOCATION_PLAYER(at);
    u8 zone = LOCATION_SLOT(at);
    u8 index = PLACE_INDEX((u16)to);
    u32 place = PLACE(player & 1, LOCATION_SLOT(zone), index);
    u16 cursor;

    GetCardAtPlace(place);
    cursor = PlaceToCursor(place);
    switch (DuelState.screen_step) {
        case 0:
            MOVE_CURSOR_TO_CARD(player, zone, cursor)
            DrawPointingHand(kind, player, zone, index, 0);
            DuelFieldState.flags &= ~FIELD_INFO_LOADED;
            if (blinks) DuelState.screen_step++;
            else DuelState.screen_running = 0;
            break;
        case 1:
            if (!FieldView.moving) {
                DrawPointingHand(kind, player, zone, index, HAS_BIT(DuelState.screen_substep, 2));
                if (++DuelState.screen_substep / (8 - SAVE_ANIMATION_SPEED) > 4) DuelState.screen_running = 0;
            }
            break;
    }
}

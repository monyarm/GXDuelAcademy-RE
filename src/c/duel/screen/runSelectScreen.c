#include "global.h"
#include "game/field.h"
#include "game/select_place.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "structs/PointingHand.h"

/* puts the cursor on a card */
void RunSelectScreen(void) {
    u8 at = SCREEN_PARAM_HIGH();
    u8 player = LOCATION_PLAYER(at);
    u8 zone = LOCATION_SLOT(at);
    u32 index = PLACE_INDEX((u16)SCREEN_PARAM_HIGH());
    u16 place = (u8)LOCATION(player, zone) | index << 8;
    u16 cursor;

    GetCardAtPlace(place);
    cursor = PlaceToCursor(place);
    MOVE_CURSOR_TO_CARD(player, zone, cursor)
    if (DuelFieldState.layout == 0) PointingHandLayout0.loaded = 0;
    if (!FieldView.moving) {
        DuelFieldState.flags &= ~FIELD_INFO_LOADED;
        DuelState.screen_running = 0;
    }
}

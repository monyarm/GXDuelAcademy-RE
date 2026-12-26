#include "global.h"
#include "game/pointing_hand.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/FieldView.h"

extern const u8 sprites_field_hands_c[];
u16 PlaceToCursor(u32 place);
u8 ScrollViewToRow(u8 row);
u32 GetPlacePositionLayout2(u32 cursor);

/* open or closed (`kind`) */
void DrawPointingHandLayout2(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    u16 cursor;
    u32 position;
    u16 x, y;
    u8 view;

    LOAD_FIELD_HAND(sprites_field_hands_c, kind, frame)
    cursor = PlaceToCursor(PLACE(player & 1, PLACE_ZONE(zone), index));
    view = ScrollViewToRow(CURSOR_ROW(cursor));
    if (view != 0) FieldView.view = view;
    position = GetPlacePositionLayout2(cursor);
    x = position;
    y = SCREEN_Y(position);
    if (kind != 0) {
        x -= 24;
        y -= 24;
    }
    if (!(FieldView.moving)) AddOamEntry(POSITION(x, y), OBJ_32x32, FIELD_HAND_TILE);
}

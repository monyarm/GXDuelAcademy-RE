#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/FieldView.h"

extern const u8 sprites_field_hands_c[];
u16 PlaceToCursor(u32 place);
u8 ScrollViewToRow(u8 row);
u32 GetPlacePositionLayout2(u32 cursor);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* open or closed (`kind`) */
void DrawPointingHandLayout2(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    u16 cursor;
    u32 position;
    u16 x, y;
    u8 view;

    switch (kind) {
        case 0:
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x8E), sprites_field_hands_c + 0x1000 + frame * 128, 4, 4,
                                  16);
            break;
        case 1:
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x8E), sprites_field_hands_c + 0x1800 + frame * 128, 4, 4,
                                  16);
            break;
    }
    cursor = PlaceToCursor(PLACE(player & 1, zone & 127, index));
    view = ScrollViewToRow(CURSOR_ROW(cursor));
    if (view != 0) FieldView.view = view;
    position = GetPlacePositionLayout2(cursor);
    x = position;
    y = SCREEN_Y(position);
    if (kind != 0) {
        x -= 24;
        y -= 24;
    }
    if (!(FieldView.moving)) AddOamEntry(POSITION(x, y), OBJ_32x32, 142);
}

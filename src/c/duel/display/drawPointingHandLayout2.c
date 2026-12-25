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
            CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x11C0, sprites_field_hands_c + 0x1000 + frame * 128, 4,
                                  4, 16);
            break;
        case 1:
            CopyTilesToObjColumns((u8 *)&OBJ_VRAM + 0x11C0, sprites_field_hands_c + 0x1800 + frame * 128, 4,
                                  4, 16);
            break;
    }
    cursor = PlaceToCursor((player & 1) << 7 | (zone & 127) | index << 8);
    view = ScrollViewToRow(cursor >> 8);
    if (view != 0) FieldView.view = view;
    position = GetPlacePositionLayout2(cursor);
    x = position;
    y = position >> 16;
    if (kind != 0) {
        x -= 24;
        y -= 24;
    }
    if (!(FieldView.moving)) AddOamEntry(x | y << 16, OBJ_32x32, 142);
}

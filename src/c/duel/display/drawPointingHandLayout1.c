#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"

extern const u8 sprites_field_hands_a[];
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);
u32 PlaceToCursor(u32 place);
u32 GetFieldCursorPosition(u16 cursor);

/* draws the hand that points at a place of the duel field, one of two pictures of it */
void DrawPointingHandLayout1(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    u16 x, y;
    u32 position;

    switch (kind) {
        case 0:
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x8E), sprites_field_hands_a + 0x1000 + frame * 128, 4, 4,
                                  16);
            break;
        case 1:
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x8E), sprites_field_hands_a + 0x1800 + frame * 128, 4, 4,
                                  16);
            break;
    }
    position = GetFieldCursorPosition(PlaceToCursor(PLACE(player & 1, zone & 127, index)));
    x = position;
    y = SCREEN_Y(position);
    if (kind != 0) {
        x -= 16;
        y -= 16;
    }
    AddOamEntry(POSITION(x, y), OBJ_32x32, 142);
}

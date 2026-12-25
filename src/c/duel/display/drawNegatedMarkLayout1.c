#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

extern const u8 sprites_field_hands_a[];
u32 GetCursorPlace(void);
u32 GetCardAtPlace(u16 place);
u32 GetFieldCursorPosition(u16 cursor);
u16 TestCardFlagAt(u32 location, u32 flag);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

void DrawNegatedMarkLayout1(void) {
    u16 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);

    if (PLACE_ZONE(place) > 10u) return;
    if (location == LOCATION_NONE) return;
    if (!LOCATION_CARD(location).face_up) return;
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        u32 position;
        u16 x, y;

        CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x21E), sprites_field_hands_a + 0x800, 2, 4, 16);
        position = GetFieldCursorPosition(DuelFieldState.cursor_column | DuelFieldState.cursor_row << 8);
        x = position;
        y = position >> 16;
        AddOamEntry(POSITION(x - 12, y - 11), OBJ_16x32, OBJ_TILE(0x21E, 1, 0));
        AddOamEntry(POSITION(x + 4, y - 11), OBJ_16x32 | OBJ_FLIP_X | OBJ_FLIP_Y, OBJ_TILE(0x21E, 1, 0));
    }
}

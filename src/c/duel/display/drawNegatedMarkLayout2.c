#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"

extern const u8 sprites_field_hands_c[];
u16 GetCursorPlace(void);
s32 GetCardAtPlace(u16 place);
u16 TestCardFlagAt(u32 location, u32 flag);
u32 GetPlacePositionLayout2(u32 cursor);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

void DrawNegatedMarkLayout2(void) {
    s32 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);

    switch (FieldView.view) {
        case 2:
            break;
        case 1:
            if ((u16)place & LOCATION_PLAYER_BIT) return;
            break;
        case 3:
            if (!((u16)place & LOCATION_PLAYER_BIT)) return;
            break;
    }
    if (PLACE_ZONE(place) > 10u) return;
    if (location == LOCATION_NONE) return;
    if (!LOCATION_CARD(location).face_up) return;
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        u32 position;
        u16 x, y;

        CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x21E), sprites_field_hands_c + 0x800, 2, 4, 16);
        position = GetPlacePositionLayout2(DuelFieldState.cursor_column | DuelFieldState.cursor_row << 8);
        x = position;
        y = position >> 16;
        AddOamEntry(POSITION(x - 16, y - 8), OBJ_16x32, OBJ_TILE(0x21E, 1, 0));
        AddOamEntry(POSITION(x, y - 8), OBJ_16x32 | OBJ_FLIP_X | OBJ_FLIP_Y, OBJ_TILE(0x21E, 1, 0));
    }
}

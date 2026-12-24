#include "global.h"
#include "game/field_marks.h"

#define ARROW_TILE 0xC8

u32 GetFieldCursorPosition(u16 cursor);

/* draws an arrow over each of the places to choose from */
void DrawPlacesToChoose(void) {
    s32 i;

    for (i = 0; i < DuelFieldState.place_count; i++) {
        u32 position = GetFieldCursorPosition(PlaceToCursor(DuelFieldState.places[i]));
        u32 x = SCREEN_X(position);
        u16 y = SCREEN_Y(position);
        s32 rise = MARK_BOUNCE_STEP;

        x -= 4;
        rise -= MARK_HEIGHT;
        AddOamEntry(x | (y + rise) << 16, OBJ_16x16, ARROW_TILE);
    }
}

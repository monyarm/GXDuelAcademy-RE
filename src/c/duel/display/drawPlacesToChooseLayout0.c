#include "global.h"
#include "structs/DuelFieldState.h"
#include "game/field_marks.h"

/* the arrow for a place of the opponent is smaller */
#define ARROW_TILE(player) (DUEL_TILE_PLACE_ARROW + 64 - (player) * 64)

u32 GetPlacePoint(u32 cursor);

void DrawPlacesToChooseLayout0(void) {
    s32 i;

    for (i = 0; i < DuelFieldState.place_count; i++) {
        u16 place = DuelFieldState.places[i];
        u32 player = PLACE_PLAYER(place);
        u32 position = GetPlacePoint(PlaceToCursor(place));
        u16 x = SCREEN_X(position);
        s32 y = SCREEN_Y(position);
        s32 rise = MARK_BOUNCE_STEP - MARK_HEIGHT;

        AddOamEntry(POSITION(x, y + rise), OBJ_16x16, ARROW_TILE(player));
    }
}

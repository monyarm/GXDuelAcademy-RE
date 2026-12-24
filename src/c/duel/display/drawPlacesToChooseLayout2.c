#include "global.h"
#include "game/field_marks.h"
#include "structs/FieldView.h"

#define ARROW_TILE 0xC8
#define DRAW_ARROW() \
    AddOamEntry((x - 7) | (y - MARK_HEIGHT + bounce) << 16, OBJ_16x16, OBJ_TILE(ARROW_TILE, 1, 0))

u32 GetPlacePositionLayout2(u16 cursor);

/* draws an arrow over each of the places to choose from that are on the screen */
void DrawPlacesToChooseLayout2(void) {
    s32 i;

    for (i = 0; i < DuelFieldState.place_count; i++) {
        u16 place = DuelFieldState.places[i];
        u32 position = GetPlacePositionLayout2(PlaceToCursor(place));
        u16 x = SCREEN_X(position);
        s32 y = SCREEN_Y(position);
        u16 bounce = MARK_BOUNCE_STEP;

        switch (FieldView.view) {
            case FIELD_VIEW_LOWER:
                if (place & LOCATION_PLAYER_BIT) break;
                DRAW_ARROW();
                break;
            case FIELD_VIEW_MIDDLE:
                if ((u8)place == PLAYER_ZONE(1, ZONE_SPELL_TRAP)) break;
                if ((place & 0x7F) == ZONE_SPELL_TRAP) y += 32;
                DRAW_ARROW();
                break;
            case FIELD_VIEW_UPPER:
                if (place & LOCATION_PLAYER_BIT) DRAW_ARROW();
                break;
        }
    }
}

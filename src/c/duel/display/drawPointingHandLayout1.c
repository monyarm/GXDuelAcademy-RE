#include "global.h"
#include "game/pointing_hand.h"
#include "game/duel.h"
#include "game/gfx.h"

extern const u8 sprites_field_hands_a[];
u32 PlaceToCursor(u32 place);
u32 GetFieldCursorPosition(u16 cursor);

/* draws the hand that points at a place of the duel field, one of two pictures of it */
void DrawPointingHandLayout1(u8 kind, u8 player, u8 zone, u8 index, u16 frame) {
    u16 x, y;
    u32 position;

    LOAD_FIELD_HAND(sprites_field_hands_a, kind, frame)
    position = GetFieldCursorPosition(PlaceToCursor(PLACE(player & 1, PLACE_ZONE(zone), index)));
    x = position;
    y = SCREEN_Y(position);
    if (kind != 0) {
        x -= 16;
        y -= 16;
    }
    AddOamEntry(POSITION(x, y), OBJ_32x32, FIELD_HAND_TILE);
}

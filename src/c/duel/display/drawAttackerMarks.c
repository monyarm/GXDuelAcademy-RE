#include "global.h"
#include "game/field_marks.h"

extern const u8 sprites_field_hands_a[];
u32 GetFieldCursorPosition(u16 cursor);

/* marks each monster of the turn player that can attack */
void DrawAttackerMarks(void) {
    s32 i;

    LOAD_ATTACKER_MARK(sprites_field_hands_a, 24, 2);
    for (i = 0; i < 5; i++) {
        u32 location = GetCardAtPlace(ATTACKER_PLACE(i));

        if (location != LOCATION_NONE && TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK)) {
            u32 position = GetFieldCursorPosition(PlaceToCursor(ATTACKER_PLACE(i)));
            u16 x = SCREEN_X(position);
            u16 y = SCREEN_Y(position);
            u32 bounce = MARK_BOUNCE_STEP;

            if (bounce == 3) bounce = 1;
            AddOamEntry((x - 4) | (y - MARK_HEIGHT + bounce) << 16, OBJ_16x16, ATTACKER_MARK_TILE);
        }
    }
}

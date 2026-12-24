#include "global.h"
#include "game/field_marks.h"
#include "structs/FieldView.h"

extern const u8 sprites_field_hands_c[];
u32 GetPlacePositionLayout2(u16 cursor);

/* marks each monster of the turn player that can attack; with the other end of the field on the screen, at its edge */
void DrawAttackerMarksLayout2(void) {
    s32 i;

    LOAD_ATTACKER_MARK(sprites_field_hands_c, 24, 4);
    for (i = 0; i <= 4; i++) {
        u32 location = GetCardAtPlace(ATTACKER_PLACE(i));
        u32 position;
        u16 x, y;
        s32 bounce;

        if (location == LOCATION_NONE || !TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK)) continue;
        position = GetPlacePositionLayout2(PlaceToCursor(ATTACKER_PLACE(i)));
        x = SCREEN_X(position);
        y = SCREEN_Y(position);
        if (DUEL_FIELD->select.turn_player == 0) {
            if (FieldView.view == FIELD_VIEW_UPPER) y = 135;
        } else {
            if (FieldView.view == FIELD_VIEW_LOWER) y = 512 - 16;
        }
        bounce = MARK_BOUNCE_STEP;
        if (bounce == 3) bounce = 1;
        AddOamEntry((x - 7) | (y - MARK_HEIGHT + bounce) << 16, OBJ_16x32,
                    OBJ_TILE(ATTACKER_MARK_TILE, 1, 0));
    }
}

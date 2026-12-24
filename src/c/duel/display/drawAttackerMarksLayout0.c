#include "global.h"
#include "game/field_marks.h"

extern const u8 sprites_field_hands[];
u32 GetPlacePoint(u16 cursor);

/* marks each monster of the turn player that can attack */
void DrawAttackerMarksLayout0(void) {
    s32 i;

    LOAD_ATTACKER_MARK(sprites_field_hands, 44, 2);
    for (i = 0; i < 5; i++) {
        u32 location = GetCardAtPlace(ATTACKER_PLACE(i));

        if (location != LOCATION_NONE && TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK)) {
            u32 position = GetPlacePoint(PlaceToCursor(ATTACKER_PLACE(i)));
            u16 x = SCREEN_X(position);
            u16 y = SCREEN_Y(position);
            u32 bounce = MARK_BOUNCE_STEP;
            s32 rise;

            if (bounce == 3) bounce = 1;
            rise = bounce - MARK_HEIGHT;
            AddOamEntry(x | (y + rise) << 16, OBJ_16x16, ATTACKER_MARK_TILE);
        }
    }
}

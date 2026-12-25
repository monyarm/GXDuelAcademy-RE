#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/negated_mark.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"

extern const u8 sprites_field_hands_c[];
u16 GetCursorPlace(void);
s32 GetCardAtPlace(u16 place);
u32 GetPlacePositionLayout2(u32 cursor);

void DrawNegatedMarkLayout2(void) {
    s32 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);

    switch (FieldView.view) {
        case FIELD_VIEW_MIDDLE:
            break;
        case FIELD_VIEW_LOWER:
            if ((u16)place & LOCATION_PLAYER_BIT) return;
            break;
        case FIELD_VIEW_UPPER:
            if (!((u16)place & LOCATION_PLAYER_BIT)) return;
            break;
    }
    RETURN_WITHOUT_FACE_UP_CARD((u32)PLACE_ZONE(place), location);
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        u32 position;
        u16 x, y;

        LOAD_NEGATED_MARK(sprites_field_hands_c + 0x800);
        position = GetPlacePositionLayout2(FIELD_CURSOR());
        x = position;
        y = SCREEN_Y(position);
        DRAW_NEGATED_MARK(x - 16, x, y - 8);
    }
}

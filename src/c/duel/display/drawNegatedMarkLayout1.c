#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/negated_mark.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

extern const u8 sprites_field_hands_a[];
u32 GetCursorPlace(void);
u32 GetCardAtPlace(u16 place);
u32 GetFieldCursorPosition(u16 cursor);

void DrawNegatedMarkLayout1(void) {
    u16 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);

    RETURN_WITHOUT_FACE_UP_CARD(PLACE_ZONE(place), location);
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        u32 position;
        u16 x, y;

        LOAD_NEGATED_MARK(sprites_field_hands_a + 0x800);
        position = GetFieldCursorPosition(FIELD_CURSOR());
        x = position;
        y = SCREEN_Y(position);
        DRAW_NEGATED_MARK(x - 12, x + 4, y - 11);
    }
}

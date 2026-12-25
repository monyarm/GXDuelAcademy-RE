#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/negated_mark.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldPosition.h"

extern const u8 sprites_field_hands[];
u32 GetCursorPlace(void);
u32 GetCardAtPlace(u16 place);

void DrawNegatedMarkLayout0(void) {
    u16 place = GetCursorPlace();
    s32 zone = PLACE_ZONE(place);
    s32 location = GetCardAtPlace(place);

    RETURN_WITHOUT_FACE_UP_CARD(zone, location);
    if (TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
        s32 x, y;
        u32 side = LOCATION_PLAYER(place);

        LOAD_NEGATED_MARK(sprites_field_hands + (68 - side * 4) * 32);
        x = field_positions_6[DuelFieldState.cursor_row - 1][DuelFieldState.cursor_column].x;
        y = field_positions_6[DuelFieldState.cursor_row - 1][DuelFieldState.cursor_column].y;
        DRAW_NEGATED_MARK(x - 8, x + 8, y - 8);
    }
}

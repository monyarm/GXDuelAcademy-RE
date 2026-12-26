#include "global.h"
#include "game/field_marks.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "game/gfx.h"
#include "game/pointing_hand.h"

u32 GetPlacePositionLayout2(u16 cursor);
void DrawCursorCardCounter(void);
void DrawAttackerMarksLayout2(void);
void DrawPlacesToChooseLayout2(void);
void DrawNegatedMarkLayout2(void);
void DrawCardLinkMarksLayout2(void);

void DrawFieldMarksLayout2(void) {
    u32 priority = 0;
    s32 shown = 0;

    if (FieldView.moving) return;
    if (SHOWS_FIELD_CURSOR()) shown = 1;
    if (shown || DuelState.looking_at_field) {
        u32 x = GetPlacePositionLayout2(FIELD_CURSOR()) & 0xFFFF;
        u32 y = HIGH_HALF(GetPlacePositionLayout2(FIELD_CURSOR()));

        switch (DuelFieldState.cursor_row) {
            case 0:
                priority = 1;
                break;
            case 5:
                x += 4;
                y -= 4;
                break;
        }
        AddOamEntry(POSITION(x, y), OBJ_32x32, OBJ_TILE(POINTER_TILE, priority, 0));
    } else {
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
    }
    DRAW_FIELD_MARKS(Layout2)
}

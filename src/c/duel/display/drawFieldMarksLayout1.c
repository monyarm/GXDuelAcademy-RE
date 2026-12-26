#include "global.h"
#include "game/field_marks.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "game/gfx.h"
#include "game/pointing_hand.h"

u32 GetFieldCursorPosition(u16 cursor);
void DrawCursorCardCounter(void);
void DrawAttackerMarksLayout1(void);
void DrawPlacesToChooseLayout1(void);
void DrawNegatedMarkLayout1(void);
void DrawCardLinkMarksLayout1(void);

void DrawFieldMarksLayout1(void) {
    s32 shown = 0;

    if (SHOWS_FIELD_CURSOR()) shown = 1;
    if (shown || DuelState.looking_at_field) {
        u32 x = GetFieldCursorPosition(FIELD_CURSOR()) & 0xFFFF;
        u32 y = HIGH_HALF(GetFieldCursorPosition(FIELD_CURSOR()));
        u32 priority = 0;

        if (DuelFieldState.cursor_row == 0) {
            priority = 1;
            x += 2;
            y += 4;
        }
        AddOamEntry(POSITION(x, y - 4), OBJ_32x32, OBJ_TILE(POINTER_TILE, priority, 0));
    } else {
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
    }
    DRAW_FIELD_MARKS(Layout1)
}

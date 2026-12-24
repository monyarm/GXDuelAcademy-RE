#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "game/gfx.h"

u32 GetPlacePositionLayout2(u16 cursor);
void F_080981B4(void);
void DrawAttackerMarksLayout2(void);
void DrawPlacesToChooseLayout2(void);
void DrawNegatedMarkLayout2(void);
void F_08080D10(void);

/* DrawFieldMarks for the duel field's layout 2 */
void DrawFieldMarksLayout2(void) {
    u32 flipped = 0;
    s32 shown = 0;

    if (FieldView.moving) return;
    if ((DuelFieldState.flags & (FIELD_CURSOR_SHOWN | FIELD_MARKS_HIDDEN)) == FIELD_CURSOR_SHOWN &&
        !DuelState.screen_running)
        shown = 1;
    if (shown || DuelState.unk_1C_29) {
        u32 x = GetPlacePositionLayout2(DuelFieldState.unk_28 | DuelFieldState.unk_29 << 8) & 0xFFFF;
        u32 y = GetPlacePositionLayout2(DuelFieldState.unk_28 | DuelFieldState.unk_29 << 8) >> 16;

        switch (DuelFieldState.unk_29) {
            case 0:
                flipped = 1;
                break;
            case 5:
                x += 4;
                y -= 4;
                break;
        }
        AddOamEntry(x | y << 16, OBJ_32x32, flipped << 10 | 14);
    } else {
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
    }
    if (!DuelState.screen_running || DuelState.unk_1C_29) F_080981B4();
    if ((DUEL_FIELD->select.phase == PHASE_BATTLE && !(DuelFieldState.flags & FIELD_MARKS_HIDDEN) &&
         !DuelState.screen_running) ||
        DuelState.unk_1C_29)
        DrawAttackerMarksLayout2();
    else DuelFieldState.flags &= ~FIELD_ATTACKER_MARK_LOADED;
    if (!DuelState.screen_running || DuelState.unk_1C_29) {
        DrawPlacesToChooseLayout2();
        DrawNegatedMarkLayout2();
        F_08080D10();
    }
}

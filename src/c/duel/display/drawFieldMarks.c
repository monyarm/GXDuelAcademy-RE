#include "global.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "game/gfx.h"

u32 GetFieldCursorPosition(u16 cursor);
void F_080981B4(void);
void DrawAttackerMarks(void);
void DrawPlacesToChoose(void);
void DrawNegatedMarkLayout1(void);
void F_0807BDE0(void);

/* draws the cursor and the marks of the duel field */
void DrawFieldMarks(void) {
    s32 shown = 0;

    if ((DuelFieldState.flags & (FIELD_CURSOR_SHOWN | FIELD_MARKS_HIDDEN)) == FIELD_CURSOR_SHOWN &&
        !DuelState.screen_running)
        shown = 1;
    if (shown || DuelState.unk_1C_29) {
        u32 x = GetFieldCursorPosition(DuelFieldState.unk_28 | DuelFieldState.unk_29 << 8) & 0xFFFF;
        u32 y = GetFieldCursorPosition(DuelFieldState.unk_28 | DuelFieldState.unk_29 << 8) >> 16;
        u32 flipped = 0;

        if (DuelFieldState.unk_29 == 0) {
            flipped = 1;
            x += 2;
            y += 4;
        }
        AddOamEntry(x | (y - 4) << 16, OBJ_32x32, flipped << 10 | 14);
    } else {
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
    }
    if (!DuelState.screen_running || DuelState.unk_1C_29) F_080981B4();
    if ((DUEL_FIELD->select.phase == PHASE_BATTLE && !(DuelFieldState.flags & FIELD_MARKS_HIDDEN) &&
         !DuelState.screen_running) ||
        DuelState.unk_1C_29)
        DrawAttackerMarks();
    else DuelFieldState.flags &= ~FIELD_ATTACKER_MARK_LOADED;
    if (!DuelState.screen_running || DuelState.unk_1C_29) {
        DrawPlacesToChoose();
        DrawNegatedMarkLayout1();
        F_0807BDE0();
    }
}

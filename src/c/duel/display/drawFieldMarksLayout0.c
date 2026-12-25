#include "global.h"
#include "structs/PointingHand.h"
#include "game/pointing_hand.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

u32 GetPlacePoint(u32 cursor);
void F_080981B4(void);
void DrawAttackerMarksLayout0(void);
void F_0807DF24(void);
void DrawNegatedMarkLayout0(void);
void F_0807DFB0(void);

void DrawFieldMarksLayout0(void) {
    s32 shown = 0;

    if ((DuelFieldState.flags & (FIELD_CURSOR_SHOWN | FIELD_MARKS_HIDDEN)) == FIELD_CURSOR_SHOWN &&
        !DuelState.screen_running)
        shown = 1;
    if (shown || DuelState.looking_at_field) {
        u32 x, y;

        if (!PointingHandLayout0.loaded) {
            PointingHandLayout0.block = 1 - PointingHandLayout0.block;
            switch (DuelFieldState.cursor_row) {
                case 0:
                    LOAD_POINTING_HAND(OBJ_32x32, 0x2400, 4, 4);
                    break;
                case 1:
                    LOAD_POINTING_HAND(OBJ_32x16, 0x2000, 4, 2);
                    break;
                case 2:
                    LOAD_POINTING_HAND(OBJ_32x16, 0x1C00, 4, 2);
                    break;
                case 3:
                    LOAD_POINTING_HAND(OBJ_32x16, 0x1800, 4, 2);
                    break;
                case 4:
                    LOAD_POINTING_HAND(OBJ_32x16, 0x1400, 4, 2);
                    break;
                case 5:
                    LOAD_POINTING_HAND(OBJ_16x16, 0x1000, 2, 2);
                    break;
            }
            PointingHandLayout0.loaded = 1;
        }
        x = GetPlacePoint(DuelFieldState.cursor_column | DuelFieldState.cursor_row << 8) & 0xFFFF;
        y = GetPlacePoint(DuelFieldState.cursor_column | DuelFieldState.cursor_row << 8) >> 16;
        AddOamEntry(POSITION(x, y), PointingHandLayout0.shape, POINTING_HAND_TILE());
    } else {
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
        PointingHandLayout0.loaded = 0;
    }
    if (!DuelState.screen_running || DuelState.looking_at_field) F_080981B4();
    if ((DUEL_FIELD->select.phase == PHASE_BATTLE && !(DuelFieldState.flags & FIELD_MARKS_HIDDEN) &&
         !DuelState.screen_running) ||
        DuelState.looking_at_field)
        DrawAttackerMarksLayout0();
    else DuelFieldState.flags &= ~FIELD_ATTACKER_MARK_LOADED;
    if (!DuelState.screen_running || DuelState.looking_at_field) {
        F_0807DF24();
        DrawNegatedMarkLayout0();
        F_0807DFB0();
    }
}

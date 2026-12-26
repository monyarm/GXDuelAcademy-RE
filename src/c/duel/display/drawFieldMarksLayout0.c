#include "global.h"
#include "game/field_marks.h"
#include "structs/PointingHand.h"
#include "game/pointing_hand.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

u32 GetPlacePoint(u32 cursor);
void DrawCursorCardCounter(void);
void DrawAttackerMarksLayout0(void);
void DrawPlacesToChooseLayout0(void);
void DrawNegatedMarkLayout0(void);
void DrawCardLinkMarksLayout0(void);

void DrawFieldMarksLayout0(void) {
    s32 shown = 0;

    if (SHOWS_FIELD_CURSOR()) shown = 1;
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
        x = GetPlacePoint(FIELD_CURSOR()) & 0xFFFF;
        y = HIGH_HALF(GetPlacePoint(FIELD_CURSOR()));
        AddOamEntry(POSITION(x, y), PointingHandLayout0.shape, POINTING_HAND_TILE());
    } else {
        DuelFieldState.flags &= ~FIELD_CURSOR_SHOWN;
        PointingHandLayout0.loaded = 0;
    }
    DRAW_FIELD_MARKS(Layout0)
}

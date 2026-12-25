#include "global.h"
#include "structs/DuelFieldState.h"

void UpdateDuelDisplay(void) {
    if (DuelFieldState.shown) {
        RunDuelScreenState();
        F_0809A588();
        DrawFieldCursor();
        if (!(DuelFieldState.flags & (FIELD_COVERED | FIELD_CHANGING_LAYOUT))) {
            DrawDuelFieldMarks();
            DrawHands();
        }
        DrawFieldStatus();
    }
}

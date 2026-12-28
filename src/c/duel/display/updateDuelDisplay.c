#include "global.h"
#include "structs/DuelFieldState.h"

void UpdateDuelDisplay(void) {
    if (DuelFieldState.shown) {
        RunDuelScreenState();
        RunFieldActivity();
        DrawCursorInfo();
        if (!(DuelFieldState.flags & (FIELD_COVERED | FIELD_CHANGING_LAYOUT))) {
            DrawDuelFieldMarks();
            DrawHands();
        }
        DrawFieldStatus();
    }
}

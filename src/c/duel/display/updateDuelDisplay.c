#include "global.h"
#include "structs/DuelFieldState.h"

void UpdateDuelDisplay(void) {
    if ((1 & *(u8 *)&DuelFieldState) != 0) {
        RunDuelScreenState();
        F_0809A588();
        DrawFieldCursor();
        if ((65 & ((u16 *)&DuelFieldState)[2]) == 0) {
            DrawDuelFieldMarks();
            DrawHands();
        }
        F_0809970C();
    }
}

#include "global.h"
#include "structs/DuelFieldState.h"

void DrawFieldMarksLayout0(void);
void DrawFieldMarks(void);
void DrawFieldMarksLayout2(void);

void DrawDuelFieldMarks(void) {
    switch ((s32)DuelFieldState.layout) {
        case 0:
            DrawFieldMarksLayout0();
            break;
        case 1:
            DrawFieldMarks();
            break;
        case 2:
            DrawFieldMarksLayout2();
            break;
    }
}

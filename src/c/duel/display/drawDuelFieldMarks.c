#include "global.h"
#include "structs/DuelFieldState.h"

void DrawFieldMarksLayout0(void);
void DrawFieldMarksLayout1(void);
void DrawFieldMarksLayout2(void);

void DrawDuelFieldMarks(void) {
    switch ((s32)DuelFieldState.layout) {
        case 0:
            DrawFieldMarksLayout0();
            break;
        case 1:
            DrawFieldMarksLayout1();
            break;
        case 2:
            DrawFieldMarksLayout2();
            break;
    }
}

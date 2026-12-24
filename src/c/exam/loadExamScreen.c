#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void LoadExamBackground(void);
void ClearExamTiles(void);
s32 LoadExaminer(void);
void F_08001958(u32);
void CreateExamPoints(void);
void DrawExamPoints(s32 points);
void LoadExamTimeBar(void);
void DrawExamTimeBar(void);

s32 LoadExamScreen(void) {
    struct ExamScreen *screen = SysState.exam_screen;

    LoadExamBackground();
    ClearExamTiles();
    LoadExaminer();
    F_08001958(0);
    CreateExamPoints();
    DrawExamPoints(0);
    screen->time_limit = 0;
    screen->time_left = 0;
    LoadExamTimeBar();
    DrawExamTimeBar();
    screen->timer = 30;
    return 1;
}

#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void FreeExamPoints(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    for (i = 0; i < 3; i++) FreeSprite(screen->points_sprites[i]);
}

void ExamPointsStub(void) {}

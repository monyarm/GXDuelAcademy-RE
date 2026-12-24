#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void ShowExamPoints(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    for (i = 0; i < 3; i++) SHOW_SPRITE(screen->points_sprites[i]);
}

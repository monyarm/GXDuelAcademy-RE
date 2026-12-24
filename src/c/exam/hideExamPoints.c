#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void HideExamPoints(void) {
    struct ExamScreen *screen = (struct ExamScreen *)SysState.exam_screen;
    u32 i;

    for (i = 0; i < 3; i++) HIDE_SPRITE(screen->points_sprites[i]);
}

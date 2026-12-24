#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void StartChoiceTextChange(void) {
    struct ExamScreen *screen = SysState.exam_screen;

    screen->frame_x = 10;
    screen->frame_y = 10;
    REG_MOSAIC = 0;
    REG_BG2CNT |= BGCNT_MOSAIC;
    screen->choice_moving = 1;
    screen->sub_step = 0;
}

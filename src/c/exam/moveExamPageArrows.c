#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

/* the exam's page arrows: hidden at either end, swinging outwards */
void MoveExamPageArrows(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;
    s32 x;

    if (screen->choice == 0 || screen->choice_moving) HIDE_SPRITE(screen->arrows[0]);
    else SHOW_SPRITE(screen->arrows[0]);
    if (screen->choice == screen->choice_count - 1 || screen->choice_moving) HIDE_SPRITE(screen->arrows[1]);
    else SHOW_SPRITE(screen->arrows[1]);
    screen->move_timer++;
    for (i = 0, x = 8; i <= 1; x += 224, i++) {
        s32 offset = Div(screen->move_timer * 8, screen->move_frames);

        if (i == 0) offset = -offset;
        screen->arrows[i]->x = x + offset;
    }
    if (screen->move_timer >= screen->move_frames) screen->move_timer = 0;
}

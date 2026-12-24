#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

s32 Div(s32 a, s32 b);
void DrawExamTimeBar(void);
void ShowExamNumber(u32);
s32 ShowExamPictureStep(void);
s32 HideExamPictureStep(void);
s32 FreeExamPictureStep(void);

/* shows the number of the question while the bar fills up in 30 frames; 1 at the end */
s32 ShowExamQuestionNumber(void) {
    s32 done = 0;
    struct ExamScreen *screen = SysState.exam_screen;

    if (!screen->step_started) {
        ShowExamNumber(LOW_BYTE(screen->progress) + 1);
        screen->timer = 30;
        screen->step_started = 1;
    }
    switch (screen->sub_step) {
        case 0:
            if (ShowExamPictureStep() == 1) {
                screen->timer = 30;
                screen->sub_step++;
            }
            break;
        case 1:
            if (--screen->timer > 0) {
                s32 value = screen->time_left;

                screen->time_left = value > Div((30 - screen->timer) * screen->time_limit, 30)
                                        ? screen->time_left
                                        : Div((30 - screen->timer) * screen->time_limit, 30);
                DrawExamTimeBar();
                screen->time_left = value;
            } else {
                screen->time_left = screen->time_limit;
                screen->time_bar_shown = 1;
                screen->sub_step++;
            }
            break;
        case 2:
            if (HideExamPictureStep() == 1) screen->sub_step++;
            break;
        case 3:
            if (FreeExamPictureStep() != 1) break;
        default:
            done = 1;
            break;
    }
    return done;
}

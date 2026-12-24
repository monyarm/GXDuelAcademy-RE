#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

u32 SpreadExamChoices(void);
u32 CreateChoiceFrame(void);
u32 ShowExamChoiceTexts(void);

u32 ShowExamChoices(void) {
    u32 done = 0;
    struct ExamScreen *screen = SysState.exam_screen;

    switch (screen->choice_kind) {
        case EXAM_CHOICE_CARDS:
        case EXAM_CHOICE_NUMBERS:
            switch (screen->sub_step) {
                case 0:
                    if (SpreadExamChoices() == 1) screen->sub_step++;
                    break;
                case 1:
                    CreateChoiceFrame();
                    screen->sub_step++;
                    break;
                default:
                    done = 1;
            }
            break;
        case EXAM_CHOICE_TEXTS:
            switch (screen->sub_step) {
                case 0:
                    if (ShowExamChoiceTexts() == 1) screen->sub_step++;
                    break;
                default:
                    screen->move_frames = 20;
                    screen->move_timer = 0;
                    done = 1;
            }
            break;
    }
    return done;
}

#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void FreeExamArrows(void);
void FreeExamCardName(void);
s32 SpreadChoicePictures(void);
void FreeChoiceSprites(void);
void FreeExamChoiceTexts(void);
void InitExamMaps(void);
void ClearQuestionLine(void);
void ScrollExamPicture(void);
void ScrollExamPictureAround(void);

/* clears the question and its choices away; 1 at the end */
s32 CloseExamQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;

    if (!screen->step_started) screen->step_started = 1;
    switch (screen->sub_step) {
        case 0:
            if (screen->choice_kind == EXAM_CHOICE_CARDS || screen->choice_kind == EXAM_CHOICE_NUMBERS) {
                FreeExamArrows();
                FreeExamCardName();
            }
            screen->timer = 0;
            screen->sub_step++;
            break;
        case 1:
            if (screen->choice_kind == EXAM_CHOICE_CARDS || screen->choice_kind == EXAM_CHOICE_NUMBERS) {
                if (SpreadChoicePictures() == 1) {
                    FreeChoiceSprites();
                    screen->sub_step++;
                }
            } else if (screen->choice_kind == EXAM_CHOICE_TEXTS) {
                FreeExamChoiceTexts();
                screen->sub_step++;
            }
            break;
        case 2:
            InitExamMaps();
            ClearQuestionLine();
            screen->cards_scroll = 0;
            screen->sub_step++;
            break;
        default:
            done = 1;
            break;
    }
    if (screen->cards_scroll) ScrollExamPicture();
    else ScrollExamPictureAround();
    return done;
}

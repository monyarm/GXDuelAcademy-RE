#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void DrawExamAnswers(void);
void F_080A5184(void);
void F_080A68C4(void);
void F_080A4F50(void);
void WriteExamQuestion(void);
void DrawExamQuestion(void);
void FillTileSquare(void);
void DrawExamTimeBar(void);

s32 ShowExamQuestion(void) {
    s32 done = 0;
    struct ExamScreen *screen = SysState.exam_screen;

    if (!screen->step_started) screen->step_started = 1;
    if (screen->question_kind == EXAM_QUESTION_CARDS) {
        switch (screen->sub_step) {
            case 0:
                DrawExamAnswers();
                F_080A5184();
                screen->sub_step++;
                break;
            case 1:
                F_080A68C4();
                F_080A4F50();
                screen->frames = 0;
                screen->cards_scroll = 1;
                screen->sub_step++;
                break;
            default:
                done = 1;
                break;
        }
    } else if (screen->question_kind == EXAM_QUESTION_TEXT) {
        switch (screen->sub_step) {
            case 0:
                WriteExamQuestion();
                DrawExamQuestion();
                FillTileSquare();
                screen->frames = 0;
                screen->cards_scroll = 0;
                screen->sub_step++;
                break;
            default:
                done = 1;
                break;
        }
    } else {
        done = 1;
    }
    DrawExamTimeBar();
    return done;
}

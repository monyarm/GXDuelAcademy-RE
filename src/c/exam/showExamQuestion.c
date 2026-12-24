#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void DrawExamAnswers(void);
void MapQuestionCards(void);
void WriteCardSumQuestion(void);
void DrawQuestionLine(void);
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
                MapQuestionCards();
                screen->sub_step++;
                break;
            case 1:
                WriteCardSumQuestion();
                DrawQuestionLine();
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

#include "global.h"
#include "game/steps.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

extern const StepFunc exam_steps[];
void UpdateExamTimeBar(void);
void SetExamCharacterExpression(u32);
void UpdateExamCharacter(void);

/* 1 once it has no step left */
s32 RunExamSteps(void) {
    struct ExamScreen *screen = SysState.exam_screen;

    if (screen != NULL && exam_steps[screen->step] != NULL) {
        if (screen->step != EXAM_STEP_START && screen->step != EXAM_STEP_GRADE) UpdateExamTimeBar();
        if (exam_steps[screen->step]()) {
            screen->step++;
            screen->sub_step = 0;
            screen->step_started = 0;
        }
        if (screen->expression) {
            SetExamCharacterExpression(screen->expression);
            screen->expression = 0;
        }
        if (screen->step != EXAM_STEP_START && screen->step != EXAM_STEP_GRADE) UpdateExamCharacter();
        return 0;
    }
    return 1;
}

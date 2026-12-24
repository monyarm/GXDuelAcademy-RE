#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void HideExamPoints(void);

/* back to loading one unless that was the last */
s32 NextExamQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 question = LOW_BYTE(screen->progress), count = HIGH_BYTE(screen->progress);

    question++;
    screen->progress = HALFWORD(question, count);
    if (question < count) screen->step = EXAM_STEP_LOAD_QUESTION - 1;
    else HideExamPoints();
    return 1;
}

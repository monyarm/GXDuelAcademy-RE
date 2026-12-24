#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 GetRightAnswerPercent(void);
s32 GetExamTimePercent(void);

s32 GetExamScore(void) {
    s32 score;

    switch (SysState.exam_screen->scoring) {
        case 0:
            score = GetRightAnswerPercent();
            break;
        case 1:
            score = GetExamTimePercent();
            break;
        default:
            score = 0;
    }
    return score;
}

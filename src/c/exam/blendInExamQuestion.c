#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 BlendInExamText(void);

s32 BlendInExamQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;

    switch (screen->question_kind) {
        case EXAM_QUESTION_CARDS:
            done = (u16)BlendInExamText();
            break;
        case EXAM_QUESTION_TEXT:
            done = (u16)BlendInExamText();
            break;
    }
    return done;
}

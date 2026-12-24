#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 GetExamScore(void);
void FreeExamPoints(void);
void UpdateHeadChecksum(void);

u32 GradeExam(void) {
    struct ExamScreen *screen = SysState.exam_screen;

    SysState.exam_screen->score = GetExamScore();
    if (SysState.exam_screen->score >= screen->pass_score) SysState.exam_screen->result = 1;
    else SysState.exam_screen->result = 2;
    SysState.vblank_callback = screen->previous_vblank_callback;
    FreeExamPoints();
    UpdateHeadChecksum();
    return 1;
}

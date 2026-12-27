#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void ResetBgAffine(void);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void InitExamDisplay(void);
void ExamVBlank(void);

s32 StartExam(void) {
    struct ExamScreen *screen = SysState.exam_screen;

    SysState.gfx_flags = 1;
    REG_DISPCNT = 0;
    ResetBgAffine();
    BgResetOffsets();
    FadeScreenToBlack();
    InitExamDisplay();
    if (screen->owns_vblank) {
        screen->previous_vblank_callback = SysState.vblank_callback;
        SysState.vblank_callback = ExamVBlank;
    }
    screen->expression = 0;
    return 1;
}

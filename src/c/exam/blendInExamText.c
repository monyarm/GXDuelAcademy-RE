#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

/* blends the lower text in, in 10 frames; 1 at the end */
s32 BlendInExamText(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;
    s32 weight;

    if (screen->frames == 0) {
        REG_BG2CNT |= BGCNT_8BPP;
        REG_DISPCNT |= DISPCNT_BG0;
        if (screen->question_kind == 1) REG_DISPCNT |= DISPCNT_BG2;
        REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0 | BLDCNT_BG2) |
                     BLDCNT_BOT(BLDCNT_BG1 | BLDCNT_BG3 | BLDCNT_OBJ | BLDCNT_BACKDROP);
        REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
    }
    if (++screen->frames == 10) {
        REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
        screen->frames = 0;
        done = 1;
    }
    weight = Div(screen->frames * 16, 10);
    REG_BLDALPHA = BLEND_WEIGHTS(weight, BLEND_FULL - weight);
    return done;
}

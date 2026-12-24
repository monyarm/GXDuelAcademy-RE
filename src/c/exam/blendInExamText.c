#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

/* blends the lower text in, in 10 frames; 1 at the end */
s32 BlendInExamText(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;
    s32 weight;

    if (screen->frames == 0) {
        REG_BG2CNT |= 128;
        REG_DISPCNT |= DISPCNT_BG0;
        if (screen->question_kind == 1) REG_DISPCNT |= DISPCNT_BG2;
        REG_BLDCNT = 0x3A45;
        REG_BLDALPHA = 0x1000;
    }
    if (++screen->frames == 10) {
        REG_BLDCNT = 0x3F3F;
        REG_BLDALPHA = 16;
        screen->frames = 0;
        done = 1;
    }
    weight = Div(screen->frames * 16, 10);
    REG_BLDALPHA = (u8)weight | (u8)(16 - weight) << 8;
    return done;
}

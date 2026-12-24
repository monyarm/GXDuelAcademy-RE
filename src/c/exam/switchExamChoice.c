#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 Div(s32 a, s32 b);
void Draw26x4Picture(u32 choice);
u32 ShowExamChoiceTexts(void);

/* blurs the text of the last choice, draws the new one and sharpens it */
void SwitchExamChoice(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    /* there is no frame around texts */
    s16 *frames = (s16 *)&screen->frame_x;
    s16 *left = (s16 *)&screen->frame_y;
    u32 blur;

    if (*frames == 0) return;
    switch (screen->sub_step) {
        case 0:
            (*left)--;
            blur = Div((*frames - *left) * 15, *frames);
            blur = (blur << 4) & 0xF0;
            REG_MOSAIC = blur;
            if (*left == 0) screen->sub_step++;
            break;
        case 1:
            Draw26x4Picture(screen->choice);
            *left = *frames;
            screen->sub_step++;
            break;
        case 2:
            ShowExamChoiceTexts();
            (*left)--;
            blur = Div(*left * 15, *frames);
            blur = (u8)blur & 15;
            REG_MOSAIC = blur;
            if (*left == 0) {
                REG_MOSAIC = 0;
                REG_BG2CNT &= ~BGCNT_MOSAIC;
                *frames = 0;
                *left = 0;
                screen->choice_moving = 0;
                screen->sub_step = 0;
            }
            break;
    }
}

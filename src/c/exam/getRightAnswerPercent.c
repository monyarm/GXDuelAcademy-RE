#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 Div(s32 a, s32 b);

/* rounded up, but never to 100 */
u32 GetRightAnswerPercent(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 percent, questions = HIGH_BYTE(screen->progress);

    if (questions == 0) percent = 0;
    else {
        percent = Div(LOW_BYTE(screen->answers) * 100 << 8, questions);
        if (percent <= 0x62FF && (percent & 0xFF)) percent = (percent >> 8) + 1;
        else percent >>= 8;
    }
    return percent;
}

#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 Div(s32 a, s32 b);

/* the pictures are 40 pixels wide and evenly spread */
s32 GetExamChoiceX(u32 choice) {
    s32 count = SysState.exam_screen->choice_count;
    s32 gap = Div(240 - count * 40, count + 1);

    return gap + (gap + 40) * choice;
}

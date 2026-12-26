#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

/* the character that asks */
s32 LoadExaminer(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u16 done = 0;

    if (screen->examiner != 0)
        while (done == 0) done = LoadLayer(0, screen->examiner, 1, 0, screen->layer_buffer);
    SetLayerPosition(0, 0x4C00D0);
    SetLayerPriority(0, 2);
    return done;
}

#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void SetLayerExpression(u32 layer, u32 expression, u32 buffer);

void SetExamCharacterExpression(u32 expression) {
    struct ExamScreen *screen = SysState.exam_screen;

    if (screen->examiner != 0) SetLayerExpression(0, (u16)expression, screen->layer_buffer);
}

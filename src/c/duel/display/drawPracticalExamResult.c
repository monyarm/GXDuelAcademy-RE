#include "global.h"

s32 DrawPracticalExamResult(void) {
    InitResultTextCanvas(0);
    DrawPracticalExamDetails(2);
    CopyResultCanvasToBg();
    return 2;
}

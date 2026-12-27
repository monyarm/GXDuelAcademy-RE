#include "global.h"

s32 DrawPracticalExamResult(void) {
    InitResultTextCanvas(0);
    F_080899DC(2);
    CopyResultCanvasToBg();
    return 2;
}

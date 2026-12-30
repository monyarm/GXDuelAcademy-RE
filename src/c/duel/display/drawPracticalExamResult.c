#include "global.h"
#include "game/duel_results.h"

s32 DrawPracticalExamResult(void) {
    InitResultTextCanvas(0);
    DrawPracticalExamDetails(2);
    CopyResultCanvasToBg();
    return 2;
}

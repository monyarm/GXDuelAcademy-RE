#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

s32 UpdateLayers();

void UpdateExamCharacter(void) {
    if (SysState.exam_screen->owns_vblank) {
        UpdateLayers();
        DrawSprites();
    }
}

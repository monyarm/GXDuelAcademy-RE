#include "global.h"
#include "structs/ScreenWork.h"

s32 AdvanceTitleScreenFrames(void) {
    s32 frames = TITLE_SCREEN->frames + 1;

    TITLE_SCREEN->frames = frames;
    return frames;
}

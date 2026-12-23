#include "global.h"
#include "game/bg.h"
#include "structs/TextState.h"

void InitTextCanvasArea(s32 width, s32 height, s32 wrap_width, s32 wrap_height) {
    InitTextCanvasWrap(width, height, 1, 2);
    TextState.wrap_width = wrap_width;
    TextState.wrap_height = wrap_height;
}

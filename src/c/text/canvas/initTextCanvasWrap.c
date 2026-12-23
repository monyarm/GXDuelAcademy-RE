#include "global.h"
#include "game/bg.h"
#include "structs/TextState.h"

void InitTextCanvasWrap(s32 width, s32 height, u16 wrap, s32 line_gap) {
    InitTextCanvas(width, height);
    TextState.wrap = wrap;
    TextState.line_gap = line_gap;
}

#include "global.h"
#include "game/bg.h"
#include "structs/TextState.h"

void InitTextCanvasClip(s32 width, s32 height, u16 clip, s32 line_gap) {
    InitTextCanvas(width, height);
    TextState.wrap = 1;
    TextState.clip = clip;
    TextState.line_gap = line_gap;
}

/* not called */
void InitTextCanvasWrapped(s32 width, s32 height, s32 wrap_width, s32 wrap_height, u16 wrap, s32 line_gap) {
    InitTextCanvasArea(width, height, wrap_width, wrap_height);
    TextState.line_gap = line_gap;
}

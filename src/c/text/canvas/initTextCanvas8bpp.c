#include "global.h"
#include "game/text.h"

void InitTextCanvas8bpp(s32 width, s32 height) {
    InitTextCanvas(width, height);
    TextState.tiles_8bpp = 1;
}

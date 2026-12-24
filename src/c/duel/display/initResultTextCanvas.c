#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void InitResultTextCanvas(u32 large) {
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = large;
    SELECT_FONT_GLYPHS();
    InitTextCanvasWrap(27, 32, 1, 1);
    TextState.pixels_4bpp = 1;
}

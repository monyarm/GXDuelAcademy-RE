#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void F_08094FB0(void) {
    InitTextCanvasWrap(26, 14, 1, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
}

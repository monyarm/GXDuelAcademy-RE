#include "global.h"
#include "game/bg.h"
#include "game/text.h"

void InitTextCanvas(s32 width, s32 height) {
    TextState.width = width;
    TextState.height = height;
    TextState.wrap = 0;
    TextState.line_gap = 0;
    TextState.tiles_8bpp = 0;
    TextState.clip = 0;
    TextState.wrap_width = TextState.width * 8;
    TextState.wrap_height = TextState.height * 8;
    if (TextState.pixels) {
        u8 *row = TextState.pixels;
        s32 i;

        for (i = 0; i < height; i++) {
            FastClearMemory(row, width * 64);
            row += width * 64;
        }
    }
    TextState.ascii = USES_ASCII_FONT();
    SELECT_FONT_GLYPHS();
}

#include "global.h"
#include "game/text.h"
#include "structs/TextState.h"

/* the size in tiles (width, height in the high half) of a box around a text at most `columns` x `rows` tiles large */
u32 MeasureWrappedText(const char *text, s32 columns, s32 rows, u16 large) {
    s32 line_gap;
    u32 size;
    s32 width, height;

    InitTextCanvasClip(columns - 2, rows - 2, 1, line_gap);
    TextState.wrap = 1;
    TextState.large = large;
    TextState.line_gap = line_gap;
    SELECT_FONT_GLYPHS();
    TextState.wrap_width--;
    size = MeasureText(0, 0, large << 8, text);
    TextState.wrap_width++;
    width = (u16)size + 8 >> 3;
    height = (s32)HIGH_HALF(size) + 8 >> 3;
    return width + 2 | height + 2 << 16;
}

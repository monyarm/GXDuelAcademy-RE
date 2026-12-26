#include "global.h"
#include "structs/TextState.h"

/* sets up copying the canvas to tiles, a row at a time (TextState.copying) */
void StartCanvasCopy(u16 *target, s32 stride, s32 background) {
    s32 low = (u16)background;
    struct TextState *text = &TextState;
    u16 zero = 0;
    s32 pixels;

    low &= 0xF;
    pixels = low * 16 | low;
    pixels = HALFWORD(pixels, pixels);
    text->copy_background = pixels;
    text->copy_stride = stride;
    text->copy_row_out = target;
    text->copy_row = zero;
    text->copy_column = zero;
    text->copy_halfword = zero;
    text->copy_tile = zero;
    text->copying = 1;
}

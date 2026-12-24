#include "global.h"
#include "game/canvas.h"
#include "structs/TextState.h"

/* copies a row of the canvas to the tiles of sprites; returns 1 while there are more */
s32 CopyTextRowToTiles(u8 *pixels) {
    if (TextState.tiles_8bpp) return 0;
    TextState.copy_out = TextState.copy_row_out;
    for (TextState.copy_column = 0; TextState.copy_column < (u32)TextState.width; TextState.copy_column++) {
        TextState.copy_in = pixels + TextState.copy_tile * 64;
        for (TextState.copy_halfword = 0; TextState.copy_halfword < 16; TextState.copy_halfword++) {
            if (TextState.copy_background) *TextState.copy_out = TextState.copy_background;
            PUT_CANVAS_PIXELS(TextState.copy_out, TextState.copy_in);
            TextState.copy_in += 4;
            TextState.copy_out++;
        }
        TextState.copy_tile++;
    }
    TextState.copy_row_out = (u16 *)((u8 *)TextState.copy_row_out + TextState.copy_stride * 32);
    TextState.copy_row++;
    if (TextState.copy_row < (u32)TextState.height) return 1;
    TextState.copying = 0;
    return 0;
}

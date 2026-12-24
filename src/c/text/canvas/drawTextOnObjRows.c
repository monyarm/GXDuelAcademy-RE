#include "global.h"
#include "game/canvas.h"
#include "structs/TextState.h"

/* DrawTextOnObj with row_tiles tiles to a row */
void DrawTextOnObjRows(void *dst, u16 row_tiles, u16 background) {
    s32 row, column, i;
    s32 tile;

    if (TextState.tiles_8bpp) return;
    FILL_4BPP(background);
    tile = 0;
    for (row = 0; row < TextState.height; row++) {
        u16 *out = dst;

        for (column = 0; column < TextState.width; column++) {
            u8 *pixels = TextState.pixels + tile * 64;

            tile++;
            for (i = 0; i < 16; i++) {
                if (background) *out = background;
                PUT_CANVAS_PIXELS(out, pixels);
                pixels += 4;
                out++;
            }
        }
        dst = (u8 *)dst + row_tiles * 32;
    }
}

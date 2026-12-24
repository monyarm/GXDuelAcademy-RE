#include "global.h"
#include "game/canvas.h"
#include "structs/TextState.h"

void F_080E0DDC(void *dst, u32 background);

/* copies the canvas to the tiles of sprites, 32 to a row */
void CopyTextToObj(void *dst, u16 background) {
    s32 row, column, i;
    s32 tile;

    if (TextState.tiles_8bpp) {
        F_080E0DDC(dst, background);
        return;
    }
    FILL_4BPP(background);
    tile = 0;
    for (row = 0; row < TextState.height; row++) {
        u16 *out = dst;

        for (column = 0; column < TextState.width; column++) {
            u8 *pixels = TextState.pixels + tile * 64;

            tile++;
            for (i = 0; i < 16; i++) {
                *out = background;
                PUT_CANVAS_PIXELS(out, pixels);
                pixels += 4;
                out++;
            }
        }
        dst = (u8 *)dst + 0x400;
    }
}

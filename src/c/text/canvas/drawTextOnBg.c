#include "global.h"
#include "game/canvas.h"
#include "structs/TextState.h"

void F_080E0CB8(void *dst, u32 background);

/* draws the canvas over tiles that follow each other; background 0 leaves what is there */
void DrawTextOnBg(u16 *dst, u16 background) {
    s32 tile, i;

    if (TextState.tiles_8bpp) {
        F_080E0CB8(dst, background);
        return;
    }
    FILL_4BPP(background);
    for (tile = 0; tile < TextState.width * TextState.height; tile++) {
        u8 *pixels = TextState.pixels + tile * 64;

        for (i = 0; i < 16; i++) {
            if (background) *dst = background;
            PUT_CANVAS_PIXELS(dst, pixels);
            dst++;
            pixels += 4;
        }
    }
}

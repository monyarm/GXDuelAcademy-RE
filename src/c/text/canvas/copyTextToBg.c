#include "global.h"
#include "game/canvas.h"
#include "structs/TextState.h"

void DrawTextMaskOnTiles(void *dst, u32 background);

void CopyWords64(void *dst, const void *src, u32 size);

/* to tiles that follow each other */
void CopyTextToBg(u16 *dst, u16 background) {
    s32 tile, i;

    if (TextState.tiles_8bpp) {
        DrawTextMaskOnTiles(dst, background);
        return;
    }
    FILL_4BPP(background);
    for (tile = 0; tile < TextState.width * TextState.height; tile++) {
        u8 *pixels = TextState.pixels + tile * 64;

        if (TextState.pixels_4bpp) {
            CopyWords64(dst, pixels, 32);
            dst += 16;
            continue;
        }
        for (i = 0; i < 16; i++) {
            *dst = background;
            PUT_CANVAS_PIXELS(dst, pixels);
            dst++;
            pixels += 4;
        }
    }
}

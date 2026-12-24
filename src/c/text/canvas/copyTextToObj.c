#include "global.h"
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
    background &= 15;
    background |= background << 4;
    background |= background << 8;
    tile = 0;
    for (row = 0; row < TextState.height; row++) {
        u16 *out = dst;

        for (column = 0; column < TextState.width; column++) {
            u8 *pixels = TextState.pixels + tile * 64;

            tile++;
            for (i = 0; i < 16; i++) {
                *out = background;
                if (pixels[0]) {
                    *out &= 0xFFF0;
                    *out |= pixels[0];
                }
                if (pixels[1]) {
                    *out &= 0xFF0F;
                    *out |= pixels[1] << 4;
                }
                if (pixels[2]) {
                    *out &= 0xF0FF;
                    *out |= pixels[2] << 8;
                }
                if (pixels[3]) {
                    *out &= 0x0FFF;
                    *out |= pixels[3] << 12;
                }
                pixels += 4;
                out++;
            }
        }
        dst = (u8 *)dst + 0x400;
    }
}

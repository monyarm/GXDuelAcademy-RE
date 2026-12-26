#include "global.h"
#include "structs/TextState.h"

/* gives the canvas' text three colours in turn, by tile: a rare card's name */
void ShadeRareCardName(void) {
    s32 width = TextState.width;
    s32 height = TextState.height;
    s32 row, column, i;

    for (row = 0; row < height; row++) {
        for (column = 0; column < width; column++) {
            u16 shade = column % 3;

            if (shade) {
                u8 *pixels = TextState.pixels + (column + row * width) * 64;

                for (i = 0; i < 32; i++) {
                    u8 left, right;

                    if (TextState.pixels_4bpp) {
                        left = LEFT_PIXEL(*pixels);
                        right = RIGHT_PIXEL(*pixels);
                    } else {
                        left = pixels[0];
                        right = pixels[1];
                    }
                    if (left > 1) left += shade;
                    if (right > 1) right += shade;
                    if (TextState.pixels_4bpp) {
                        *pixels = PIXEL_PAIR(left, right);
                    } else {
                        *pixels++ = left;
                        *pixels = right;
                    }
                    pixels++;
                }
            }
        }
    }
}

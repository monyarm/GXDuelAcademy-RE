#include "global.h"
#include "game/canvas.h"
#include "game/cutin.h"
#include "game/text.h"
#include "structs/TextState.h"

/* a width in pixels to one in sprites of 32, rounded up */
static inline void PixelsToSprites(u16 *width) {
    if (*width % 32) *width = *width / 32 + 1;
    else *width = *width / 32;
}

/* with a shadow. The canvas is 96 tiles wide: each third goes on two rows of OBJ tiles */
void LoadCutInText(const char *text) {
    s32 row, column, i;
    s32 top, bottom;
    u8 *canvas;
    u16 *tiles = (u16 *)((u8 *)&OBJ_VRAM + 0x2800);

    InitTextCanvas(96, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(2, 2, 0x2001, text);
    DrawText(2, 2, 15, text);
    top = 0;
    bottom = 96;
    for (row = 0, canvas = TextState.pixels; row < 6; row++) {
        u16 *out = tiles;

        for (column = 0; column < 32; column++) {
            u8 *pixels;
            s32 halfword_pixels = 4;

            if (row & 1) {
                pixels = canvas + bottom * 64;
                bottom++;
            } else {
                pixels = canvas + top * 64;
                top++;
            }
            for (i = 0; i < 16; i++) {
                *out = 0;
                PUT_CANVAS_PIXELS(out, pixels);
                pixels += halfword_pixels;
                out++;
            }
        }
        tiles += 32 * 16;
    }
    CUTIN_TEXT_SPRITES = GetTextWidth(text) + 2;
    PixelsToSprites(&CUTIN_TEXT_SPRITES);
}

#include "global.h"
#include "structs/TextState.h"
void PlotPixel8bpp(u32 x, u32 y, u8 color, u32 canvas);

/* draws an 8x8 tile of 4 bits a pixel on an 8-bit canvas; color 0 stays clear, `palette` is added to the others */
void DrawTile4bppOn8bpp(u32 position, u16 palette, const u16 *tile, u32 canvas) {
    u16 x = position;
    u32 y = SCREEN_Y(position);
    u16 row, half, i;

    if (tile != NULL) {
        for (row = 0; row < 8; row++) {
            for (half = 0; half < 2; half++) {
                u16 pixels = *tile;

                for (i = 0; i < 4; i++) {
                    s32 color = pixels >> (i * 4) & 15;

                    if (color) PlotPixel8bpp(x + i + half * 4, y + row, color + palette, canvas);
                }
                tile++;
            }
        }
    }
}

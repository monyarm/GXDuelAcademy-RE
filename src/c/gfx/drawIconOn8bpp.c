#include "global.h"
#include "game/gfx.h"

void LoadPaletteAt(u32 palette, const void *colors);
void DrawTile4bppOn8bpp(u32 position, u16 palette, const void *tile, void *canvas);

/* draws a picture of 2 x 2 tiles on an 8bpp canvas, and loads its palette */
void DrawIconOn8bpp(u32 position, void *canvas, u16 palette, const u8 *tiles, const void *colors) {
    u32 x = (u16)position, y = SCREEN_Y(position);

    LoadPaletteAt(palette, colors);
    DrawTile4bppOn8bpp(POSITION(x, y), palette, tiles, canvas);
    tiles += 32;
    DrawTile4bppOn8bpp(POSITION(x + 8, y), palette, tiles, canvas);
    tiles += 32;
    DrawTile4bppOn8bpp(POSITION(x, y + 8), palette, tiles, canvas);
    tiles += 32;
    DrawTile4bppOn8bpp(POSITION(x + 8, y + 8), palette, tiles, canvas);
}

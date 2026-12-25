#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

void DrawTileOnCanvas(u32 position, u16 color, const void *tile, const void *palette);

/* one 8x8 tile after the other */
void DrawCardImageIcon16(u32 position, u16 color, const u8 *tiles, const void *palette) {
    u16 x = position;
    u16 y = SCREEN_Y(position);

    DrawTileOnCanvas(POSITION(x, y), color, tiles, palette);
    tiles += 32;
    DrawTileOnCanvas(POSITION(x + 8, y), color, tiles, palette);
    tiles += 32;
    DrawTileOnCanvas(POSITION(x, y + 8), color, tiles, palette);
    tiles += 32;
    DrawTileOnCanvas(POSITION(x + 8, y + 8), color, tiles, palette);
}

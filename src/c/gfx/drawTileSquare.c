#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
void DrawObjTile8bpp(u32 position, u32, const u8 *tile, u32);

void DrawTileSquare(u32 position, u16 to, const u8 *tiles, u8 palette) {
    u16 x = position;
    u16 y = SCREEN_Y(position);

    DrawObjTile8bpp(POSITION(x, y), to, tiles, palette);
    tiles += 32;
    DrawObjTile8bpp(POSITION(x + 8, y), to, tiles, palette);
    tiles += 32;
    DrawObjTile8bpp(POSITION(x, y + 8), to, tiles, palette);
    tiles += 32;
    DrawObjTile8bpp(POSITION(x + 8, y + 8), to, tiles, palette);
}

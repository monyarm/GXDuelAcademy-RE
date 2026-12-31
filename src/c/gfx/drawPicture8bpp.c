#include "global.h"
#include "game/gfx.h"
#include "game/picture_8bpp.h"

u32 DrawPicture8bpp(u16 place, u16 color, u16 tile, const u8 *picture) {
    const u16 *scene = (const u16 *)picture;
    const u16 *tile_count = (const u16 *)((const u8 *)scene + (8 + scene[0] * 2));
    const vu16 *tiles = (const vu16 *)((const u8 *)scene + (16 + scene[0] * 2));
    u16 *tiles_out = (u16 *)(BG_TILE_ADDRESS(1, 0) + tile * 32);
    const u16 *cell_count = (const u16 *)((const u8 *)tiles + *tile_count * 64);
    const u16 *cells = cell_count + 4;
    u16 i;

    for (i = 0; i < *tile_count * 32; i++) {
        u16 pixels = *tiles;

        if (pixels & 0xFF00) pixels += color << 8;
        if (pixels & 0xFF) pixels += color;
        *tiles_out++ = pixels;
        tiles++;
    }
    LoadDataInWordChuncks(BG_COLOR(color), picture + 8, scene[0] * 2);
    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 cell = CELL_COLUMN(at);
        u16 *map;

        at = CELL_ROW(at);
        cell |= CELL_ROW_OFFSET(at);
        cell += place;
        map = (u16 *)&VRAM;
        map[cell] = CELL_TILE(entry) + tile / 2;
    }
    return *tile_count;
}

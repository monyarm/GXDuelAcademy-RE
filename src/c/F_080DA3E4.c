#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

/* loads a picture (counted palette and tiles) to a BG tile block; returns the tile count */
u32 F_080DA3E4(u16 color, u16 tile, const u16 *picture, u32 block) {
    const u16 *tile_count = (const u16 *)((const u8 *)picture + 8 + picture[0] * 2);
    const u8 *tiles = (const u8 *)picture + 16 + picture[0] * 2;

    LoadDataInWordChuncks((u8 *)&VRAM + ((u8)block << 14) + tile * 32, tiles, *tile_count * 32);
    LoadDataInWordChuncks((u16 *)&PLTT + color, (const u8 *)picture + 8, picture[0] * 2);
    return *tile_count;
}

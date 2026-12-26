#include "global.h"

/* a movie's tiles: their number and then the tiles, at file[3] */
void LoadMovieTiles(const s32 *file, u16 tile) {
    const u16 *tiles = (const u16 *)((const u8 *)file + file[3]);

    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(tile), tiles + 2, *tiles * 32);
}

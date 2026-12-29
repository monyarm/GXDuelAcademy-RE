#include "global.h"
#include "strings/debug_strings.h"
#include "structs/TileMovie.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void DebugPrintf(const char *format, ...);
void JustReturnsToo(void);

/* loads the palette and the tiles of all pictures, one behind the other, and goes to the first frame */
void ObjAnimeLoadAno(const u16 *file, struct TileMovie *movie) {
    u8 *dst;
    u16 i, tile, count;

    movie->file = file;
    movie->position = file;
    REG_DISPCNT |= DISPCNT_OBJ_1D;
    LoadDataInWordChuncks(OBJ_PALETTE(15), file, 32);
    count = movie->position[16];
    movie->position += 17;
    movie->picture_count = count;
    movie->position += count * 2;
    dst = &OBJ_VRAM;
    dst += movie->tile * 32;
    tile = movie->tile;
    for (i = 0; i < movie->picture_count; i++) {
        u16 tile_count = NextHalfword(movie);

        LoadDataInWordChuncks(dst, movie->position, tile_count * 32);
        dst += tile_count * 32;
        movie->position += tile_count * 16;
        tile += tile_count;
    }
    movie->frame_count = NextHalfword(movie);
    movie->frame = 0;
    StartTileMovie(movie);
    DebugPrintf(str_objanime_loadano_use_d_d_n, movie->tile, tile);
    JustReturnsToo();
}

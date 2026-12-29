#include "global.h"
#include "structs/TileMovie.h"

/* goes to the first frame: behind the pictures, each a size in tiles and the tiles */
void StartTileMovie(struct TileMovie *movie) {
    const u16 *data = movie->file;
    u16 count = data[16];
    u16 i;

    data += 17;
    movie->picture_count = count;
    movie->position = data + count * 2;
    for (i = 0; i < movie->picture_count; i++) {
        u16 tiles = NextHalfword(movie);

        movie->position += tiles * 16;
    }
    movie->frame_count = NextHalfword(movie);
    movie->frame = 0;
}

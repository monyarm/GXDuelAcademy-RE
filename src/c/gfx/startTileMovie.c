#include "global.h"

struct TileMovie
{
    const u16 *file;
    const u16 *position;
    u16 unk_8;
    u16 frame_count;
    u16 frame;
    u16 picture_count;
    u16 piece_count;
};

/* goes to the first frame: behind the pictures, each a size in tiles and the tiles */
void StartTileMovie(struct TileMovie *movie) {
    const u16 *data = movie->file;
    u16 count = data[16];
    u16 i;

    data += 17;
    movie->picture_count = count;
    movie->position = data + count * 2;
    for (i = 0; i < movie->picture_count; i++) {
        u16 tiles = *movie->position;

        movie->position++;
        movie->position += tiles * 16;
    }
    {
        u16 frames = *movie->position++;

        movie->frame_count = frames;
        movie->frame = 0;
    }
}

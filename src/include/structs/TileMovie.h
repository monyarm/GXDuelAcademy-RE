#ifndef TILE_MOVIE_H
#define TILE_MOVIE_H

struct TileMovie
{
    const u16 *file;
    const u16 *position;
    u16 tile; /* its first in the OBJ tiles */
    u16 frame_count;
    u16 frame;
    u16 picture_count;
    u16 piece_count;
};

void StartTileMovie(struct TileMovie *movie);

#endif
